import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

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

  /// Copy the live Isar database to [backupPath].
  Future<void> backupDatabase(String backupPath) async {
    // Validate extension
    if (!backupPath.endsWith('.db')) {
      throw Exception('Backup file must have a .db extension');
    }
    await _isar.copyToFile(backupPath);
  }

  /// Replace the live database with the file at [restorePath], then
  /// close Isar so the caller can prompt a restart.
  Future<void> restoreDatabase(String restorePath) async {
    final sourceFile = File(restorePath);

    // Validate file exists
    if (!await sourceFile.exists()) {
      throw Exception('Backup file not found at $restorePath');
    }

    // Validate extension
    if (!restorePath.toLowerCase().endsWith('.db')) {
      throw Exception('Invalid file: only .db backup files can be imported');
    }

    // Validate file is not empty
    final fileSize = await sourceFile.length();
    if (fileSize == 0) {
      throw Exception('Backup file is empty and cannot be imported');
    }

    // Determine the live database file path (Isar default name = "default")
    final dir = await getApplicationDocumentsDirectory();
    final destFile = File('${dir.path}/default.isar');

    // Copy backup over the live database, then close Isar
    await _isar.close();
    await sourceFile.copy(destFile.path);
  }

  /// Wipe all collections.
  Future<void> clearAllData() async {
    await _isar.writeTxn(() async {
      await _isar.clear();
    });
  }
}
