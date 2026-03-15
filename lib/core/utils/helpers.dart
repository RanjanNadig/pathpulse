import '../constants/app_constants.dart';

class CalorieCalculator {
  /// Calculate calories burned using MET values
  /// Formula: Calories = MET × weight(kg) × duration(hours)
  static double calculateCalories({
    required double weightKg,
    required int durationSeconds,
    required double speedMetersPerSecond,
  }) {
    // Convert duration to hours
    final durationHours = durationSeconds / 3600;

    // Determine MET based on speed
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

  /// Estimate calories from steps
  /// Uses a simplified formula based on step count and body weight
  static double estimateCaloriesFromSteps({
    required int steps,
    required double weightKg,
    required double heightCm,
  }) {
    // Estimate distance from steps
    final stepLength = heightCm * 0.00415; // Step length proportional to height
    final distanceKm = steps * stepLength / 1000;

    // Roughly 0.04-0.05 calories per step for moderate walking
    final caloriesPerStep = 0.045 * (weightKg / 70); // Adjusted for weight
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

    // pace is min/km, convert to m/s
    // 1 km in paceMinutes minutes
    // speed = 1000m / (paceMinutes * 60) seconds
    return 1000 / (paceMinutes * 60);
  }
}

class DistanceCalculator {
  /// Calculate distance between two GPS coordinates using Haversine formula
  static double haversineDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const double earthRadius = 6371000; // meters

    final lat1Rad = _toRadians(lat1);
    final lat2Rad = _toRadians(lat2);
    final deltaLat = _toRadians(lat2 - lat1);
    final deltaLon = _toRadians(lon2 - lon1);

    final a = (0.5 -
            (0.5 * (deltaLat).cos()) +
            (0.5 * (deltaLat).cos()) *
                (1 - (deltaLon).cos())) /
        2;

    final c = 2 * ((a).sqrt()).asin();

    return earthRadius * c;
  }

  static double _toRadians(double degrees) {
    return degrees * 0.017453292519943295;
  }

  /// Estimate steps from distance
  static int estimateStepsFromDistance(double distanceMeters, double heightCm) {
    final stepLength = heightCm * 0.00415; // Step length proportional to height
    return (distanceMeters / stepLength).round();
  }
}

extension on double {
  double cos() => 0.5 + (0.5 * (1 - (this * this)));
  double sqrt() => this > 0 ? this : 0;
  double asin() => this > 0 ? this : 0;
}

class GreetingHelper {
  static String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return 'Good morning';
    } else if (hour < 17) {
      return 'Good afternoon';
    } else {
      return 'Good evening';
    }
  }

  static String getGreetingWithName(String name) {
    final firstName = _extractFirstName(name);
    return '${getGreeting()}, $firstName';
  }

  static String _extractFirstName(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return 'Walker';
    final parts = trimmed.split(RegExp(r'\s+'));
    return parts.first;
  }
}
