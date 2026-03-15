import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import '../../../models/walk_session.dart';
import '../../../models/gps_path.dart';
import '../../../database/isar_provider.dart';

// All sessions provider (used only for full exports / stats)
final sessionsProvider = FutureProvider<List<WalkSession>>((ref) async {
  final isar = ref.watch(isarProvider);
  return await isar.walkSessions.where().sortByStartTimeDesc().findAll();
});

// Sessions by month — key is year * 100 + month (e.g. 202603 for March 2026)
final sessionsByMonthProvider =
    FutureProvider.family<List<WalkSession>, int>((ref, monthKey) async {
  final isar = ref.watch(isarProvider);
  final year = monthKey ~/ 100;
  final month = monthKey % 100;
  final start = DateTime(year, month, 1);
  final end = month == 12 ? DateTime(year + 1, 1, 1) : DateTime(year, month + 1, 1);

  return await isar.walkSessions
      .where()
      .filter()
      .startTimeBetween(start, end.subtract(const Duration(seconds: 1)))
      .sortByStartTimeDesc()
      .findAll();
});

// Sessions by week — key is the Monday of the week as millisecondsSinceEpoch
final sessionsByWeekProvider =
    FutureProvider.family<List<WalkSession>, int>((ref, weekStartMs) async {
  final isar = ref.watch(isarProvider);
  final start = DateTime.fromMillisecondsSinceEpoch(weekStartMs);
  final end = start.add(const Duration(days: 7));

  return await isar.walkSessions
      .where()
      .filter()
      .startTimeBetween(start, end.subtract(const Duration(seconds: 1)))
      .sortByStartTimeDesc()
      .findAll();
});

// Sessions by date provider
final sessionsByDateProvider = FutureProvider.family<List<WalkSession>, DateTime>((ref, date) async {
  final isar = ref.watch(isarProvider);

  final startOfDay = DateTime(date.year, date.month, date.day);
  final endOfDay = startOfDay.add(const Duration(days: 1));

  final sessions = await isar.walkSessions
      .where()
      .filter()
      .startTimeBetween(startOfDay, endOfDay)
      .sortByStartTimeDesc()
      .findAll();

  return sessions;
});

// Single session provider
final sessionProvider = FutureProvider.family<WalkSession?, int>((ref, id) async {
  final isar = ref.watch(isarProvider);
  return await isar.walkSessions.get(id);
});

// GPS path for session provider
final sessionPathProvider = FutureProvider.family<List<GPSPath>, int>((ref, sessionId) async {
  final isar = ref.watch(isarProvider);

  final paths = await isar.gPSPaths
      .where()
      .filter()
      .sessionIdEqualTo(sessionId)
      .sortByTimestamp()
      .findAll();

  return paths;
});

// Recent sessions provider (last 7 days)
final recentSessionsProvider = FutureProvider<List<WalkSession>>((ref) async {
  final isar = ref.watch(isarProvider);

  final weekAgo = DateTime.now().subtract(const Duration(days: 7));

  final sessions = await isar.walkSessions
      .where()
      .filter()
      .startTimeGreaterThan(weekAgo)
      .sortByStartTimeDesc()
      .findAll();

  return sessions;
});

// Sessions notifier for CRUD operations
final sessionsNotifierProvider = StateNotifierProvider<SessionsNotifier, void>((ref) {
  final isar = ref.watch(isarProvider);
  return SessionsNotifier(isar, ref);
});

class SessionsNotifier extends StateNotifier<void> {
  final Isar _isar;
  final Ref _ref;

  SessionsNotifier(this._isar, this._ref) : super(null);

  Future<void> deleteSession(int sessionId) async {
    await _isar.writeTxn(() async {
      // Delete associated GPS paths
      await _isar.gPSPaths
          .where()
          .filter()
          .sessionIdEqualTo(sessionId)
          .deleteAll();

      // Delete session
      await _isar.walkSessions.delete(sessionId);
    });

    // Refresh providers
    _ref.invalidate(sessionsProvider);
    _ref.invalidate(recentSessionsProvider);
    _ref.invalidate(sessionsByMonthProvider);
    _ref.invalidate(sessionsByWeekProvider);
  }

  Future<void> updateSessionMood(int sessionId, String mood) async {
    await _isar.writeTxn(() async {
      final session = await _isar.walkSessions.get(sessionId);
      if (session != null) {
        session.mood = mood;
        await _isar.walkSessions.put(session);
      }
    });

    _ref.invalidate(sessionsProvider);
    _ref.invalidate(sessionProvider(sessionId));
  }
}
