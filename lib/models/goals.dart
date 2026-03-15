import 'package:isar/isar.dart';

part 'goals.g.dart';

@collection
class Goals {
  Id id = 0; // Single goals config, always ID 0

  // Daily step goal
  int dailyStepGoal = 10000;

  // Daily distance goal in meters
  int dailyDistanceGoal = 5000; // 5km default

  // Weekly distance goal in meters
  int weeklyDistanceGoal = 35000; // 35km default

  // Weekly active days goal
  int weeklyActiveDaysGoal = 5;

  // Calorie goal (optional)
  int? dailyCalorieGoal;

  Goals();

  Goals.create({
    this.dailyStepGoal = 10000,
    this.dailyDistanceGoal = 5000,
    this.weeklyDistanceGoal = 35000,
    this.weeklyActiveDaysGoal = 5,
    this.dailyCalorieGoal,
  });

  // Helper getters
  double get dailyDistanceInKm => dailyDistanceGoal / 1000;
  double get weeklyDistanceInKm => weeklyDistanceGoal / 1000;
}
