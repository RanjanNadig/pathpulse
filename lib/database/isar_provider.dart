import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

final isarProvider = Provider<Isar>((ref) {
  throw UnimplementedError('isarProvider must be overridden in main.dart');
});

// Database service provider
final databaseServiceProvider = Provider<DatabaseService>((ref) {
  final isar = ref.watch(isarProvider);
  return DatabaseService(isar);
});

class DatabaseService {
  final Isar _isar;

  DatabaseService(this._isar);

  // Backup database to file
  Future<String> backupDatabase(String backupPath) async {
    await _isar.copyToFile(backupPath);
    return backupPath;
  }

  // Restore database from file (requires app restart)
  Future<void> restoreDatabase(String restorePath) async {
    // This would require app restart to take effect
    await _isar.close();
    // The app would need to reopen with the restored file
  }

  // Clear all data
  Future<void> clearAllData() async {
    await _isar.writeTxn(() async {
      await _isar.clear();
    });
  }
}
