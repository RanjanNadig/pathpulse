import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../models/gps_path.dart';

// Location state
class LocationState {
  final bool isTracking;
  final Position? currentPosition;
  final List<LatLng> pathPoints;
  final String? error;

  LocationState({
    this.isTracking = false,
    this.currentPosition,
    this.pathPoints = const [],
    this.error,
  });

  LocationState copyWith({
    bool? isTracking,
    Position? currentPosition,
    List<LatLng>? pathPoints,
    String? error,
  }) {
    return LocationState(
      isTracking: isTracking ?? this.isTracking,
      currentPosition: currentPosition ?? this.currentPosition,
      pathPoints: pathPoints ?? this.pathPoints,
      error: error,
    );
  }
}

// Location service provider
final locationServiceProvider = StateNotifierProvider<LocationService, LocationState>((ref) {
  return LocationService();
});

class LocationService extends StateNotifier<LocationState> {
  StreamSubscription<Position>? _positionStreamSubscription;
  final List<LatLng> _pathPoints = [];
  int? _currentSessionId;

  LocationService() : super(LocationState());

  // Check and request location permission
  Future<bool> checkPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      state = state.copyWith(error: 'Location service is disabled');
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        state = state.copyWith(error: 'Location permission denied');
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      state = state.copyWith(error: 'Location permission denied forever');
      return false;
    }

    return true;
  }

  // Get current position
  Future<Position?> getCurrentPosition() async {
    try {
      final hasPermission = await checkPermission();
      if (!hasPermission) return null;

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return null;
    }
  }

  // Start tracking
  Future<void> startTracking(int sessionId) async {
    final hasPermission = await checkPermission();
    if (!hasPermission) return;

    _currentSessionId = sessionId;
    _pathPoints.clear();

    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 5, // Update every 5 meters
      timeLimit: Duration(seconds: 5),
    );

    _positionStreamSubscription = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen((Position position) {
      // Filter by accuracy
      if (position.accuracy > 30) return;

      final point = LatLng(position.latitude, position.longitude);
      _pathPoints.add(point);

      state = state.copyWith(
        currentPosition: position,
        pathPoints: List.from(_pathPoints),
        isTracking: true,
      );
    });

    state = state.copyWith(isTracking: true);
  }

  // Stop tracking
  Future<void> stopTracking() async {
    await _positionStreamSubscription?.cancel();
    _positionStreamSubscription = null;
    _currentSessionId = null;
    state = state.copyWith(isTracking: false);
  }

  // Get GPS path points for current session
  List<GPSPath> getPathPoints() {
    if (_currentSessionId == null) return [];

    return _pathPoints.asMap().entries.map((entry) {
      return GPSPath(
        sessionId: _currentSessionId!,
        latitude: entry.value.latitude,
        longitude: entry.value.longitude,
        timestamp: DateTime.now().subtract(Duration(
          milliseconds: (_pathPoints.length - entry.key - 1) * 5000,
        )),
        accuracy: 10.0, // Default accuracy for stored points
      );
    }).toList();
  }

  // Clear path
  void clearPath() {
    _pathPoints.clear();
    state = state.copyWith(pathPoints: []);
  }

  @override
  void dispose() {
    _positionStreamSubscription?.cancel();
    super.dispose();
  }
}
