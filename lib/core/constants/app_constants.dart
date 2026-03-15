import 'package:flutter/material.dart';

class AppConstants {
  // App name
  static const String appName = 'PathPulse';
  static const String appTagline = 'Track Your Journey';
  static const String appVersion = '1.2.0';

  // GPS tracking settings
  static const int gpsUpdateIntervalSeconds = 5;
  static const int gpsUpdateDistanceMeters = 5;
  static const double gpsAccuracyThresholdMeters = 30.0;

  // Step estimation
  static const double averageStepLengthMeters = 0.762; // Average adult step length

  // MET values for walking (Metabolic Equivalent of Task)
  static const double metWalkingSlow = 2.0; // < 3.2 km/h
  static const double metWalkingModerate = 3.5; // 3.2 - 4.7 km/h
  static const double metWalkingBrisk = 5.0; // 4.8 - 6.4 km/h
  static const double metWalkingFast = 6.5; // > 6.4 km/h

  // Default goals
  static const int defaultStepGoal = 10000;
  static const int defaultDistanceGoal = 5000; // meters
  static const int defaultWeeklyDistanceGoal = 35000; // meters
  static const int defaultWeeklyActiveDaysGoal = 5;

  // Mood options
  static const Map<String, String> moodOptions = {
    'great': 'Great Walk',
    'normal': 'Normal Walk',
    'tired': 'Tired',
    'stressed': 'Stressed',
    'energetic': 'Energetic',
  };

  // Mood icons (Material icons — no emojis)
  static const Map<String, IconData> moodIcons = {
    'great':     Icons.sentiment_very_satisfied_rounded,
    'normal':    Icons.sentiment_neutral_rounded,
    'tired':     Icons.bedtime_rounded,
    'stressed':  Icons.warning_amber_rounded,
    'energetic': Icons.directions_run_rounded,
  };

  // Accent colors
  static const Map<String, String> accentColorNames = {
    'neonGreen': 'Neon Green',
    'neonRed': 'Neon Red',
    'neonYellow': 'Neon Yellow',
  };

  // Map settings
  static const double defaultMapZoom = 15.0;
  static const double minMapZoom = 10.0;
  static const double maxMapZoom = 18.0;
  // CARTO tiles — minimal styled, no API key required
  // Dark mode uses two layers: tinted base + sharp label overlay
  static const String mapTileDarkBaseUrl =
      'https://a.basemaps.cartocdn.com/dark_nolabels/{z}/{x}/{y}.png';
  static const String mapTileDarkLabelsUrl =
      'https://a.basemaps.cartocdn.com/dark_only_labels/{z}/{x}/{y}.png';
  // Keep full versions for light mode and history screen fallback
  static const String mapTileDarkUrl =
      'https://a.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}.png';
  static const String mapTileLightUrl =
      'https://a.basemaps.cartocdn.com/light_all/{z}/{x}/{y}.png';

  // Notification channel
  static const String notificationChannelId = 'pathpulse_tracking';
  static const String notificationChannelName = 'Walking Tracking';
  static const int notificationId = 1;
}
