import 'dart:math' as math;

import '../constants/app_constants.dart';

class CalorieCalculator {
  /// Calculate calories burned using MET values
  /// Formula: Calories = MET × weight(kg) × duration(hours)
  static double calculateCalories({
    required double weightKg,
    required int durationSeconds,
    required double speedMetersPerSecond,
  }) {
    final durationHours = durationSeconds / 3600;
    final speedKmH = speedMetersPerSecond * 3.6;
    double met;

    if (speedKmH < 3.2) {
      met = AppConstants.metWalkingSlow;
    } else if (speedKmH < 4.8) {
      met = AppConstants.metWalkingModerate;
    } else if (speedKmH < 6.5) {
      met = AppConstants.metWalkingBrisk;
    } else {
      met = AppConstants.metWalkingFast;
    }

    return met * weightKg * durationHours;
  }

  /// Estimate calories from steps when GPS distance is unavailable
  static double estimateCaloriesFromSteps({
    required int steps,
    required double weightKg,
    required double heightCm,
  }) {
    final caloriesPerStep = 0.045 * (weightKg / 70);
    return steps * caloriesPerStep;
  }
}

class PaceCalculator {
  /// Calculate pace in minutes per kilometer
  static double calculatePace({
    required int durationSeconds,
    required double distanceMeters,
  }) {
    if (distanceMeters <= 0) return 0;
    final durationMinutes = durationSeconds / 60;
    final distanceKm = distanceMeters / 1000;
    return durationMinutes / distanceKm;
  }

  /// Format pace as MM:SS string
  static String formatPace(double paceMinutes) {
    if (paceMinutes <= 0 || paceMinutes.isInfinite) return '--:--';
    final minutes = paceMinutes.floor();
    final seconds = ((paceMinutes - minutes) * 60).round();
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  /// Calculate speed in m/s from pace
  static double paceToSpeed(double paceMinutes) {
    if (paceMinutes <= 0) return 0;
    return 1000 / (paceMinutes * 60);
  }
}

class DistanceCalculator {
  /// Calculate distance between two GPS coordinates using the Haversine formula.
  /// Returns distance in metres.
  static double haversineDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const double earthRadius = 6371000; // metres

    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);
    final lat1Rad = _toRadians(lat1);
    final lat2Rad = _toRadians(lat2);

    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1Rad) *
            math.cos(lat2Rad) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);

    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadius * c;
  }

  static double _toRadians(double degrees) => degrees * math.pi / 180;

  /// Estimate steps from distance
  static int estimateStepsFromDistance(double distanceMeters, double heightCm) {
    final stepLength = heightCm * 0.00415;
    return (distanceMeters / stepLength).round();
  }
}

class GreetingHelper {
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  static String getGreetingWithName(String name) {
    return '${getGreeting()}, ${_extractFirstName(name)}';
  }

  static String _extractFirstName(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return 'Walker';
    return trimmed.split(RegExp(r'\s+')).first;
  }
}
