import 'package:isar/isar.dart';

part 'user_profile.g.dart';

@collection
class UserProfile {
  Id id = 0; // Single user profile, always ID 0

  String name = '';
  double height = 170.0; // in cm
  double weight = 70.0; // in kg
  int age = 25;
  String gender = 'male'; // 'male' or 'female'

  // Theme preferences
  String accentColor = 'neonGreen'; // 'neonGreen', 'neonRed', 'neonYellow'
  String themeMode = 'system'; // 'light', 'dark', 'system'

  // Onboarding completed flag
  bool onboardingCompleted = false;

  // Created at
  DateTime createdAt = DateTime.now();

  // Helper methods
  double get heightInMeters => height / 100;

  double get bmi => weight / (heightInMeters * heightInMeters);

  // BMR calculation using Mifflin-St Jeor equation
  double get bmr {
    if (gender == 'male') {
      return 10 * weight + 6.25 * height - 5 * age + 5;
    } else {
      return 10 * weight + 6.25 * height - 5 * age - 161;
    }
  }

  UserProfile();

  UserProfile.create({
    required this.name,
    required this.height,
    required this.weight,
    required this.age,
    required this.gender,
    this.accentColor = 'neonGreen',
    this.themeMode = 'system',
  }) {
    onboardingCompleted = true;
    createdAt = DateTime.now();
  }
}
