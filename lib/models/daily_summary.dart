import 'package:isar/isar.dart';

part 'daily_summary.g.dart';

@collection
class DailySummary {
  Id? id;

  // Date (stored as DateTime at midnight)
  DateTime date = DateTime.now();

  // Daily totals
  int totalSteps = 0;
  double totalDistanceInMeters = 0.0;
  double totalCalories = 0.0;
  int totalDurationInSeconds = 0;

  // Number of sessions
  int sessionCount = 0;

  // Goal achievements
  bool stepGoalAchieved = false;
  bool distanceGoalAchieved = false;

  DailySummary();

  DailySummary.create({required this.date});

  // Helper getters
  @ignore
  double get totalDistanceInKm => totalDistanceInMeters / 1000;
  @ignore
  Duration get totalDuration => Duration(seconds: totalDurationInSeconds);

  String get formattedDuration {
    final hours = totalDuration.inHours;
    final minutes = totalDuration.inMinutes.remainder(60);
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }

  String get formattedDistance {
    if (totalDistanceInKm >= 1) {
      return '${totalDistanceInKm.toStringAsFixed(2)} km';
    } else {
      return '${totalDistanceInMeters.toStringAsFixed(0)} m';
    }
  }
}
