import 'dart:developer';

import 'package:injectable/injectable.dart';
import 'package:medication_reminder/core/database/database.dart';
import 'package:medication_reminder/features/sync/data/datasources/remote_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

@injectable
class SyncWorker {
  SyncWorker(this._database, this._remoteDataSource);

  final AppDatabase _database;
  final RemoteDataSource _remoteDataSource;

  static const String _lastSyncKey = 'jorati_last_sync_utc';

  Future<void> sync() async {
    log('Starting SyncWorker execution...');
    final prefs = await SharedPreferences.getInstance();

    // 1. Push local changes
    final outboxItems = await _database.select(_database.syncOutboxTable).get();
    if (outboxItems.isNotEmpty) {
      log('Syncing ${outboxItems.length} outbox items...');
      final payload = outboxItems
          .map(
            (item) => {
              'id': item.id,
              'entityType': item.entityType,
              'entityId': item.entityId,
              'operation': item.operation,
              'payload': item.payloadJson,
              'createdAt': item.createdAt.toUtc().toIso8601String(),
            },
          )
          .toList();

      final success = await _remoteDataSource.pushOutboxItems(payload);
      if (!success) {
        throw Exception('The server did not confirm the sync upload.');
      }
      await (_database.delete(
        _database.syncOutboxTable,
      )..where((item) => item.id.isIn(outboxItems.map((e) => e.id)))).go();
      log('Successfully pushed outbox items to remote server.');
    }

    // 2. Pull remote changes
    final lastSyncStr = prefs.getString(_lastSyncKey);
    final since = lastSyncStr != null
        ? DateTime.tryParse(lastSyncStr) ??
            DateTime.now().subtract(const Duration(days: 7))
        : DateTime.now().subtract(const Duration(days: 7));

    final changes = await _remoteDataSource.pullChanges(since);
    final serverTimestamp = changes['serverTimestamp']?.toString() ??
        DateTime.now().toUtc().toIso8601String();

    // 3. Process remote deletions (Tombstones)
    final deletedMedIds = (changes['deletedMedicationIds'] as List<dynamic>?)
            ?.cast<String>() ??
        [];
    if (deletedMedIds.isNotEmpty) {
      await (_database.delete(_database.medicationsTable)
            ..where((m) => m.id.isIn(deletedMedIds)))
          .go();
      await (_database.delete(_database.doseEventsTable)
            ..where((e) => e.medicationId.isIn(deletedMedIds)))
          .go();
    }

    // 4. Update last sync timestamp
    await prefs.setString(_lastSyncKey, serverTimestamp);
    log('Pull completed successfully: $serverTimestamp');
  }
}
