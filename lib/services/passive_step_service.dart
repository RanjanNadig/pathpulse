import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pedometer/pedometer.dart';

import '../core/utils/app_prefs.dart';

class PassiveStepState {
  final int todaySteps;
  final bool isAvailable;

  const PassiveStepState({this.todaySteps = 0, this.isAvailable = false});
}

final passiveStepServiceProvider =
    StateNotifierProvider<PassiveStepService, PassiveStepState>((ref) {
  final service = PassiveStepService();
  // Start or stop the pedometer whenever the setting changes.
  ref.listen<bool>(
    appPrefsProvider.select((p) => p.passiveStepTrackingEnabled),
    (_, enabled) => service.setEnabled(enabled),
    fireImmediately: true,
  );
  return service;
});

/// Counts steps all day using the hardware pedometer — no location required.
/// Stores a daily baseline in a JSON file so it survives app restarts.
/// Exposes [todaySteps] as the running total since midnight.
/// The pedometer only runs when [setEnabled(true)] has been called.
class PassiveStepService extends StateNotifier<PassiveStepState> {
  StreamSubscription<StepCount>? _sub;
  int _baseline = 0;
  DateTime _baselineDate = DateTime(2000);
  bool _baselineLoaded = false; // not final — set to true after first load
  static const _fileName = 'step_baseline.json';

  PassiveStepService() : super(const PassiveStepState());

  /// Start or stop the pedometer stream based on [enabled].
  Future<void> setEnabled(bool enabled) async {
    if (enabled) {
      if (_sub != null) return; // already running
      if (!_baselineLoaded) await _loadBaseline();
      _sub = Pedometer.stepCountStream.listen(
        _onStep,
        onError: (_) {
          state = const PassiveStepState(isAvailable: false);
        },
      );
    } else {
      _sub?.cancel();
      _sub = null;
      state = const PassiveStepState(isAvailable: false);
    }
  }

  Future<void> _onStep(StepCount event) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Roll over baseline at midnight
    if (_baselineDate != today) {
      _baseline = event.steps;
      _baselineDate = today;
      await _saveBaseline(event.steps, today);
    }

    final daySteps = (event.steps - _baseline).clamp(0, 999999);
    state = PassiveStepState(todaySteps: daySteps, isAvailable: true);
  }

  Future<void> _loadBaseline() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/$_fileName');
      if (!await file.exists()) return;

      final data = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      final savedDate = DateTime.parse(data['date'] as String);
      final today = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day);

      if (savedDate == today) {
        _baseline = data['baseline'] as int;
        _baselineDate = today;
      }
      // If it's a stale baseline from a past day, we wait for the first
      // pedometer event to set a fresh one.
    } catch (_) {
      // Baseline unavailable — first pedometer tick will set it
    } finally {
      _baselineLoaded = true;
    }
  }

  Future<void> _saveBaseline(int baseline, DateTime date) async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/$_fileName');
      await file.writeAsString(jsonEncode({
        'date': date.toIso8601String(),
        'baseline': baseline,
      }));
    } catch (_) {}
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
