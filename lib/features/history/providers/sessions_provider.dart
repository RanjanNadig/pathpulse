import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import '../../../models/walk_session.dart';
import '../../../models/gps_path.dart';
import '../../../database/isar_provider.dart';

// All sessions provider
final sessionsProvider = FutureProvider<List<WalkSession>>((ref) async {
  final isar = ref.watch(isarProvider);

  final sessions = await isar.walkSessions
      .where()
      .sortByStartTimeDesc()
      .findAll();

  return sessions;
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
