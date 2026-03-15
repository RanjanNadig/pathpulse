import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import '../models/walk_session.dart';
import '../models/gps_path.dart';
import '../models/daily_summary.dart';
import '../models/goals.dart';
import '../models/streaks.dart';
import '../models/user_profile.dart';
import '../database/isar_provider.dart';
import 'location_service.dart';
import 'step_service.dart';
import 'notification_service.dart';
import '../core/utils/helpers.dart';

// Tracking state
enum TrackingStatus { idle, tracking, paused }

class TrackingState {
  final TrackingStatus status;
  final WalkSession? currentSession;
  final int durationSeconds;
  final double distanceMeters;
  final int steps;
  final double calories;
  final double currentPace;
  final double averagePace;
  final DateTime? startTime;
  final bool stepsOnly; // true = no GPS, pedometer only

  TrackingState({
    this.status = TrackingStatus.idle,
    this.currentSession,
    this.durationSeconds = 0,
    this.distanceMeters = 0,
    this.steps = 0,
    this.calories = 0,
    this.currentPace = 0,
    this.averagePace = 0,
    this.startTime,
    this.stepsOnly = false,
  });

  TrackingState copyWith({
    TrackingStatus? status,
    WalkSession? currentSession,
    int? durationSeconds,
    double? distanceMeters,
    int? steps,
    double? calories,
    double? currentPace,
    double? averagePace,
    DateTime? startTime,
    bool? stepsOnly,
  }) {
    return TrackingState(
      status: status ?? this.status,
      currentSession: currentSession ?? this.currentSession,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      steps: steps ?? this.steps,
      calories: calories ?? this.calories,
      currentPace: currentPace ?? this.currentPace,
      averagePace: averagePace ?? this.averagePace,
      startTime: startTime ?? this.startTime,
      stepsOnly: stepsOnly ?? this.stepsOnly,
    );
  }
}

// Tracking service provider
final trackingServiceProvider = StateNotifierProvider<TrackingService, TrackingState>((ref) {
  final isar = ref.watch(isarProvider);
  final locationService = ref.watch(locationServiceProvider.notifier);
  final stepService = ref.watch(stepServiceProvider.notifier);
  final notifications = ref.watch(notificationServiceProvider);
  return TrackingService(isar, locationService, stepService, notifications);
});

class TrackingService extends StateNotifier<TrackingState> {
  final Isar _isar;
  final LocationService _locationService;
  final StepService _stepService;
  final NotificationService _notifications;

  Timer? _durationTimer;
  Timer? _saveTimer;
  final List<GPSPath> _currentPath = [];
  UserProfile? _userProfile;

  TrackingService(this._isar, this._locationService, this._stepService,
      this._notifications)
      : super(TrackingState()) {
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    _userProfile = await _isar.userProfiles.get(0);
  }

  // Start a new walking session
  // [stepsOnly] = true skips GPS entirely — only pedometer + timer
  Future<void> startSession({bool stepsOnly = false}) async {
    final session = WalkSession.create(
      startTime: DateTime.now(),
      trackingMode: stepsOnly ? 'steps_only' : 'both',
    );

    // Save session to get ID
    final sessionId = await _isar.writeTxn(() async {
      return await _isar.walkSessions.put(session);
    });
    session.id = sessionId;

    // Start location only when needed
    if (!stepsOnly) {
      await _locationService.startTracking(sessionId);
    }
    _stepService.startSession();

    // Start timers
    _startTimers();

    state = TrackingState(
      status: TrackingStatus.tracking,
      currentSession: session,
      startTime: DateTime.now(),
      stepsOnly: stepsOnly,
    );

    // Show persistent notification immediately
    await _notifications.showTrackingNotification(
      durationSeconds: 0,
      steps: 0,
      distanceKm: 0,
      stepsOnly: stepsOnly,
    );
  }

  // Pause the session
  void pauseSession() {
    _durationTimer?.cancel();
    _stepService.stopSession();
    if (!state.stepsOnly) _locationService.stopTracking();
    state = state.copyWith(status: TrackingStatus.paused);
  }

  // Resume the session
  Future<void> resumeSession() async {
    if (!state.stepsOnly) {
      final sessionId = state.currentSession?.id;
      if (sessionId != null) await _locationService.startTracking(sessionId);
    }
    _stepService.startSession();
    _startTimers();
    state = state.copyWith(status: TrackingStatus.tracking);
  }

  // Stop and save the session
  Future<WalkSession?> stopSession({String? mood}) async {
    _durationTimer?.cancel();
    _saveTimer?.cancel();

    if (!state.stepsOnly) await _locationService.stopTracking();
    final steps = _stepService.stopSession();

    final session = state.currentSession;
    if (session == null) return null;

    // Update session with final data
    session.endTime = DateTime.now();
    session.durationInSeconds = state.durationSeconds;
    session.distanceInMeters = state.distanceMeters;
    session.steps = steps;
    session.calories = state.calories;
    session.averagePace = state.averagePace;
    session.mood = mood;

    // Save session
    await _isar.writeTxn(() async {
      await _isar.walkSessions.put(session);

      // Save GPS path
      final pathPoints = _locationService.getPathPoints();
      if (pathPoints.isNotEmpty) {
        await _isar.gPSPaths.putAll(pathPoints);
      }
    });

    // Update daily summary
    await _updateDailySummary(session);

    // Dismiss persistent notification
    await _notifications.dismissTrackingNotification();

    // Reset state
    _currentPath.clear();
    state = TrackingState();

    return session;
  }

  // Discard current session
  Future<void> discardSession() async {
    _durationTimer?.cancel();
    _saveTimer?.cancel();

    if (!state.stepsOnly) await _locationService.stopTracking();
    _stepService.resetSession();
    await _notifications.dismissTrackingNotification();

    final session = state.currentSession;
    if (session != null) {
      await _isar.writeTxn(() async {
        await _isar.walkSessions.delete(session.id!);
      });
    }

    _currentPath.clear();
    state = TrackingState();
  }

  void _startTimers() {
    // Duration timer - updates every second
    _durationTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.status != TrackingStatus.tracking) return;

      final newDuration = state.durationSeconds + 1;

      // Calculate metrics
      final locationState = _locationService.state;
      final stepState = _stepService.state;

      // Calculate distance from path
      double distance = 0;
      final points = locationState.pathPoints;
      if (points.length > 1) {
        for (int i = 1; i < points.length; i++) {
          distance += DistanceCalculator.haversineDistance(
            points[i - 1].latitude,
            points[i - 1].longitude,
            points[i].latitude,
            points[i].longitude,
          );
        }
      }

      // Calculate pace
      final avgPace = PaceCalculator.calculatePace(
        durationSeconds: newDuration,
        distanceMeters: distance,
      );

      // Calculate calories
      double calories = 0;
      if (_userProfile != null) {
        if (distance > 0 && newDuration > 0) {
          final speed = distance / newDuration; // m/s
          calories = CalorieCalculator.calculateCalories(
            weightKg: _userProfile!.weight,
            durationSeconds: newDuration,
            speedMetersPerSecond: speed,
          );
        } else if (stepState.sessionSteps > 0) {
          calories = CalorieCalculator.estimateCaloriesFromSteps(
            steps: stepState.sessionSteps,
            weightKg: _userProfile!.weight,
            heightCm: _userProfile!.height,
          );
        }
      }

      final updatedState = state.copyWith(
        durationSeconds: newDuration,
        distanceMeters: distance,
        steps: stepState.sessionSteps,
        calories: calories,
        averagePace: avgPace,
      );
      state = updatedState;

      // Update persistent notification every 5 seconds to avoid I/O overhead
      if (newDuration % 5 == 0) {
        _notifications.showTrackingNotification(
          durationSeconds: newDuration,
          steps: stepState.sessionSteps,
          distanceKm: distance / 1000.0,
          stepsOnly: state.stepsOnly,
        );
      }
    });
  }

  Future<void> _updateDailySummary(WalkSession session) async {
    final today = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );

    await _isar.writeTxn(() async {
      // Find or create daily summary
      var summary = await _isar.dailySummarys
          .where()
          .filter()
          .dateEqualTo(today)
          .findFirst();

      if (summary == null) {
        summary = DailySummary.create(date: today);
      }

      // Update totals
      summary.totalSteps += session.steps;
      summary.totalDistanceInMeters += session.distanceInMeters;
      summary.totalCalories += session.calories;
      summary.totalDurationInSeconds += session.durationInSeconds;
      summary.sessionCount += 1;

      // Check goals
      final goals = await _isar.goals.get(0);
      if (goals != null) {
        summary.stepGoalAchieved = summary.totalSteps >= goals.dailyStepGoal;
        summary.distanceGoalAchieved =
            summary.totalDistanceInMeters >= goals.dailyDistanceGoal;
      }

      await _isar.dailySummarys.put(summary);
    });

    // Update streak outside the write transaction
    final saved = await _isar.dailySummarys
        .where()
        .filter()
        .dateEqualTo(today)
        .findFirst();
    if (saved != null &&
        (saved.stepGoalAchieved || saved.distanceGoalAchieved)) {
      await _updateStreak();
    }
  }

  Future<void> _updateStreak() async {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    final streaks = await _isar.streaks.get(0) ?? Streaks();

    // Skip if already counted today
    if (streaks.lastActivityDate != null) {
      final last = DateTime(
        streaks.lastActivityDate!.year,
        streaks.lastActivityDate!.month,
        streaks.lastActivityDate!.day,
      );
      if (last == todayDate) return;
    }

    if (streaks.shouldContinueStreak(today)) {
      streaks.incrementStreak();
    } else {
      // Either first time or gap > 1 day → reset then start fresh
      streaks.resetStreak();
      streaks.incrementStreak();
    }

    await _isar.streaks.put(streaks);
  }
}
