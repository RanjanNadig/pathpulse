import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  final service = NotificationService();
  service.init();
  return service;
});

class NotificationService {
  static const int _trackingId = 1;
  static const String _channelId = 'pathpulse_tracking';
  static const String _channelName = 'Walk Tracking';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);

    // Create the notification channel (Android 8+)
    const channel = AndroidNotificationChannel(
      _channelId,
      _channelName,
      description: 'Live walk tracking updates',
      importance: Importance.low, // low = no sound, no heads-up
      playSound: false,
      enableVibration: false,
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    // Request POST_NOTIFICATIONS permission on Android 13+
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  /// Show or update the persistent tracking notification.
  Future<void> showTrackingNotification({
    required int durationSeconds,
    required int steps,
    required double distanceKm,
    required bool stepsOnly,
  }) async {
    final h = durationSeconds ~/ 3600;
    final m = (durationSeconds % 3600) ~/ 60;
    final s = durationSeconds % 60;
    final durationStr = h > 0
        ? '$h:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}'
        : '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';

    final body = stepsOnly
        ? '$durationStr  ·  $steps steps'
        : '$durationStr  ·  $steps steps  ·  ${distanceKm.toStringAsFixed(2)} km';

    const androidDetails = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: 'Live walk tracking updates',
      importance: Importance.low,
      priority: Priority.low,
      ongoing: true,          // can't be swiped away during walk
      autoCancel: false,
      playSound: false,
      enableVibration: false,
      showWhen: false,
      icon: '@mipmap/ic_launcher',
    );

    await _plugin.show(
      _trackingId,
      'PathPulse — Walk in progress',
      body,
      const NotificationDetails(android: androidDetails),
    );
  }

  /// Dismiss the tracking notification when walk ends.
  Future<void> dismissTrackingNotification() async {
    await _plugin.cancel(_trackingId);
  }

  /// Weekly backup reminder notification.
  Future<void> showBackupReminderNotification() async {
    const androidDetails = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: 'Live walk tracking updates',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      autoCancel: true,
      icon: '@mipmap/ic_launcher',
    );

    await _plugin.show(
      2,
      'Back up your PathPulse data',
      'Your walks, routes and progress are stored locally. Back up now so you never lose them.',
      const NotificationDetails(android: androidDetails),
    );
  }
}
