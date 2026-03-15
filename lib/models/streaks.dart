import 'package:isar/isar.dart';

part 'streaks.g.dart';

@collection
class Streaks {
  Id id = 0; // Single streaks record, always ID 0

  // Current streak
  int currentStreak = 0;

  // Longest streak ever
  int longestStreak = 0;

  // Last activity date (for streak calculation)
  DateTime? lastActivityDate;

  // Streak history (dates when goals were achieved)
  List<DateTime> streakDates = [];

  Streaks();

  // Check if streak should continue or reset
  bool shouldContinueStreak(DateTime today) {
    if (lastActivityDate == null) return false;
    final difference = today.difference(lastActivityDate!).inDays;
    return difference == 1; // Streak continues if last activity was yesterday
  }

  // Check if streak should reset
  bool shouldResetStreak(DateTime today) {
    if (lastActivityDate == null) return true;
    final difference = today.difference(lastActivityDate!).inDays;
    return difference > 1; // Reset if more than 1 day gap
  }

  // Increment streak
  void incrementStreak() {
    currentStreak++;
    if (currentStreak > longestStreak) {
      longestStreak = currentStreak;
    }
    lastActivityDate = DateTime.now();
    streakDates.add(DateTime.now());
  }

  // Reset streak
  void resetStreak() {
    currentStreak = 0;
  }
}
