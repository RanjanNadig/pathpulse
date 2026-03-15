import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

final appPrefsProvider = StateNotifierProvider<AppPrefsNotifier, AppPrefs>((ref) {
  return AppPrefsNotifier();
});

class AppPrefs {
  final bool passiveStepTrackingEnabled;
  final bool biometricEnabled;
  final DateTime? lastBackupReminderDate;

  const AppPrefs({
    this.passiveStepTrackingEnabled = true,
    this.biometricEnabled = false,
    this.lastBackupReminderDate,
  });

  bool get backupReminderDue {
    if (lastBackupReminderDate == null) return true;
    return DateTime.now().difference(lastBackupReminderDate!).inDays >= 7;
  }

  AppPrefs copyWith({
    bool? passiveStepTrackingEnabled,
    bool? biometricEnabled,
    DateTime? lastBackupReminderDate,
    bool clearLastBackupReminder = false,
  }) =>
      AppPrefs(
        passiveStepTrackingEnabled:
            passiveStepTrackingEnabled ?? this.passiveStepTrackingEnabled,
        biometricEnabled: biometricEnabled ?? this.biometricEnabled,
        lastBackupReminderDate: clearLastBackupReminder
            ? null
            : (lastBackupReminderDate ?? this.lastBackupReminderDate),
      );

  Map<String, dynamic> toJson() => {
        'passiveStepTrackingEnabled': passiveStepTrackingEnabled,
        'biometricEnabled': biometricEnabled,
        'lastBackupReminderDate': lastBackupReminderDate?.toIso8601String(),
      };

  factory AppPrefs.fromJson(Map<String, dynamic> json) => AppPrefs(
        passiveStepTrackingEnabled:
            json['passiveStepTrackingEnabled'] as bool? ?? true,
        biometricEnabled: json['biometricEnabled'] as bool? ?? false,
        lastBackupReminderDate:
            json['lastBackupReminderDate'] != null
                ? DateTime.parse(json['lastBackupReminderDate'] as String)
                : null,
      );
}

class AppPrefsNotifier extends StateNotifier<AppPrefs> {
  static const _fileName = 'app_prefs.json';

  AppPrefsNotifier() : super(const AppPrefs()) {
    _load();
  }

  /// Static helpers for use before ProviderScope is available (e.g. main()).
  static Future<AppPrefs> loadDirect() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/$_fileName');
      if (await file.exists()) {
        final json = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
        return AppPrefs.fromJson(json);
      }
    } catch (_) {}
    return const AppPrefs();
  }

  static Future<void> markReminderSentDirect() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/$_fileName');
      AppPrefs current = const AppPrefs();
      if (await file.exists()) {
        final json = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
        current = AppPrefs.fromJson(json);
      }
      final updated = current.copyWith(lastBackupReminderDate: DateTime.now());
      await file.writeAsString(jsonEncode(updated.toJson()));
    } catch (_) {}
  }

  Future<void> _load() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/$_fileName');
      if (await file.exists()) {
        final json = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
        state = AppPrefs.fromJson(json);
      }
    } catch (_) {}
  }

  Future<void> _save() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/$_fileName');
      await file.writeAsString(jsonEncode(state.toJson()));
    } catch (_) {}
  }

  Future<void> setPassiveStepTracking(bool enabled) async {
    state = state.copyWith(passiveStepTrackingEnabled: enabled);
    await _save();
  }

  Future<void> setBiometric(bool enabled) async {
    state = state.copyWith(biometricEnabled: enabled);
    await _save();
  }

  Future<void> markBackupReminderSent() async {
    state = state.copyWith(lastBackupReminderDate: DateTime.now());
    await _save();
  }
}
