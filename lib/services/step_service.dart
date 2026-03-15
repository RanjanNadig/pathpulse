import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pedometer/pedometer.dart';

// Step state
class StepState {
  final int steps;
  final int initialSteps;
  final int sessionSteps;
  final bool isCounting;
  final String? error;

  StepState({
    this.steps = 0,
    this.initialSteps = 0,
    this.sessionSteps = 0,
    this.isCounting = false,
    this.error,
  });

  StepState copyWith({
    int? steps,
    int? initialSteps,
    int? sessionSteps,
    bool? isCounting,
    String? error,
  }) {
    return StepState(
      steps: steps ?? this.steps,
      initialSteps: initialSteps ?? this.initialSteps,
      sessionSteps: sessionSteps ?? this.sessionSteps,
      isCounting: isCounting ?? this.isCounting,
      error: error,
    );
  }
}

// Step service provider
final stepServiceProvider = StateNotifierProvider<StepService, StepState>((ref) {
  return StepService();
});

class StepService extends StateNotifier<StepState> {
  StreamSubscription<StepCount>? _stepCountSubscription;
  StreamSubscription<PedestrianStatus>? _pedestrianStatusSubscription;
  bool _sensorAvailable = true;

  StepService() : super(StepState()) {
    _initPedometer();
  }

  void _initPedometer() {
    // Check if pedometer is available
    _pedestrianStatusSubscription = Pedometer.pedestrianStatusStream.listen(
      (PedestrianStatus event) {
        // Pedestrian status changed
      },
      onError: (error) {
        _sensorAvailable = false;
        state = state.copyWith(error: 'Pedometer not available on this device');
      },
    );

    // Listen to step count
    _stepCountSubscription = Pedometer.stepCountStream.listen(
      (StepCount event) {
        final steps = event.steps;
        final sessionSteps = state.isCounting
            ? steps - state.initialSteps
            : state.sessionSteps;

        state = state.copyWith(
          steps: steps,
          sessionSteps: sessionSteps,
        );
      },
      onError: (error) {
        _sensorAvailable = false;
        state = state.copyWith(error: 'Step counter error: $error');
      },
    );
  }

  bool get isSensorAvailable => _sensorAvailable;

  // Start counting steps for a session
  void startSession() {
    state = state.copyWith(
      initialSteps: state.steps,
      sessionSteps: 0,
      isCounting: true,
    );
  }

  // Stop counting and return session steps
  int stopSession() {
    final sessionSteps = state.sessionSteps;
    state = state.copyWith(isCounting: false);
    return sessionSteps;
  }

  // Reset session
  void resetSession() {
    state = state.copyWith(
      initialSteps: state.steps,
      sessionSteps: 0,
      isCounting: false,
    );
  }

  // Get current session steps
  int get sessionSteps => state.sessionSteps;

  @override
  void dispose() {
    _stepCountSubscription?.cancel();
    _pedestrianStatusSubscription?.cancel();
    super.dispose();
  }
}
