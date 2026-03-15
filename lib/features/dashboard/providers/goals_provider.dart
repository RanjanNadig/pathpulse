import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import '../../../models/goals.dart';
import '../../../models/streaks.dart';
import '../../../models/daily_summary.dart';
import '../../../database/isar_provider.dart';

// Goals provider
final goalsProvider = StateNotifierProvider<GoalsNotifier, Goals?>((ref) {
  final isar = ref.watch(isarProvider);
  return GoalsNotifier(isar);
});

class GoalsNotifier extends StateNotifier<Goals?> {
  final Isar _isar;

  GoalsNotifier(this._isar) : super(null) {
    loadGoals();
  }

  Future<void> loadGoals() async {
    final goals = await _isar.goals.get(0);
    if (goals != null) {
      state = goals;
    } else {
      // Create default goals
      state = Goals.create();
      await _isar.writeTxn(() async {
        await _isar.goals.put(state!);
      });
    }
  }

  Future<void> updateGoals(Goals goals) async {
    goals.id = 0;
    await _isar.writeTxn(() async {
      await _isar.goals.put(goals);
    });
    state = goals;
  }

  Future<void> setStepGoal(int steps) async {
    final goals = state ?? Goals.create();
    goals.dailyStepGoal = steps;
    await updateGoals(goals);
  }

  Future<void> setDistanceGoal(int meters) async {
    final goals = state ?? Goals.create();
    goals.dailyDistanceGoal = meters;
    await updateGoals(goals);
  }
}

// Streaks provider
final streaksProvider = StateNotifierProvider<StreaksNotifier, Streaks?>((ref) {
  final isar = ref.watch(isarProvider);
  return StreaksNotifier(isar);
});

class StreaksNotifier extends StateNotifier<Streaks?> {
  final Isar _isar;

  StreaksNotifier(this._isar) : super(null) {
    loadStreaks();
  }

  Future<void> loadStreaks() async {
    final streaks = await _isar.streaks.get(0);
    if (streaks != null) {
      state = streaks;
    } else {
      state = Streaks();
      await _isar.writeTxn(() async {
        await _isar.streaks.put(state!);
      });
    }
  }

  Future<void> updateStreakForGoalAchievement() async {
    final streaks = state ?? Streaks();
    final today = DateTime.now();

    // Check if already updated today
    if (streaks.lastActivityDate != null) {
      final lastDate = DateTime(
        streaks.lastActivityDate!.year,
        streaks.lastActivityDate!.month,
        streaks.lastActivityDate!.day,
      );
      final currentDate = DateTime(today.year, today.month, today.day);

      if (lastDate == currentDate) {
        return; // Already counted for today
      }
    }

    // Check streak status
    if (streaks.shouldContinueStreak(today)) {
      streaks.incrementStreak();
    } else if (streaks.shouldResetStreak(today)) {
      streaks.resetStreak();
      streaks.incrementStreak();
    }

    await _isar.writeTxn(() async {
      await _isar.streaks.put(streaks);
    });

    state = streaks;
  }

  Future<void> checkAndUpdateStreak() async {
    final streaks = state ?? Streaks();
    final today = DateTime.now();

    // Check if we need to reset the streak due to inactivity
    if (streaks.shouldResetStreak(today)) {
      streaks.resetStreak();
      await _isar.writeTxn(() async {
        await _isar.streaks.put(streaks);
      });
      state = streaks;
    }
  }
}

// Daily summary provider
final dailySummaryProvider = StateNotifierProvider<DailySummaryNotifier, DailySummary?>((ref) {
  final isar = ref.watch(isarProvider);
  return DailySummaryNotifier(isar);
});

class DailySummaryNotifier extends StateNotifier<DailySummary?> {
  final Isar _isar;

  DailySummaryNotifier(this._isar) : super(null) {
    loadTodaySummary();
  }

  Future<void> loadTodaySummary() async {
    final today = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );

    var summary = await _isar.dailySummarys
        .where()
        .filter()
        .dateEqualTo(today)
        .findFirst();

    state = summary;
  }

  Future<void> refresh() async {
    await loadTodaySummary();
  }
}

// Weekly summaries provider
final weeklySummariesProvider = FutureProvider<List<DailySummary>>((ref) async {
  final isar = ref.watch(isarProvider);

  final now = DateTime.now();
  final weekAgo = now.subtract(const Duration(days: 7));

  final summaries = await isar.dailySummarys
      .where()
      .filter()
      .dateGreaterThan(weekAgo)
      .sortByDateDesc()
      .findAll();

  return summaries;
});

// Monthly summaries — key is year * 100 + month (e.g. 202603 for March 2026)
final monthlySummariesProvider =
    FutureProvider.family<List<DailySummary>, int>((ref, monthKey) async {
  final isar = ref.watch(isarProvider);
  final year = monthKey ~/ 100;
  final month = monthKey % 100;
  final start = DateTime(year, month, 1);
  final end = month == 12
      ? DateTime(year + 1, 1, 1)
      : DateTime(year, month + 1, 1);

  return await isar.dailySummarys
      .where()
      .filter()
      .dateGreaterThan(start.subtract(const Duration(seconds: 1)))
      .dateLessThan(end)
      .findAll();
});

// Last week (7–14 days ago) for week-over-week comparison
final lastWeekSummariesProvider = FutureProvider<List<DailySummary>>((ref) async {
  final isar = ref.watch(isarProvider);
  final today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  final start = today.subtract(const Duration(days: 14));
  final end = today.subtract(const Duration(days: 7));

  return await isar.dailySummarys
      .where()
      .filter()
      .dateGreaterThan(start.subtract(const Duration(seconds: 1)))
      .dateLessThan(end.add(const Duration(seconds: 1)))
      .findAll();
});
