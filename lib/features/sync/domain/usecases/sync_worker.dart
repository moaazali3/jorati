import 'dart:developer';

import 'package:injectable/injectable.dart';
import 'package:medication_reminder/core/database/database.dart';
import 'package:medication_reminder/features/sync/data/datasources/remote_data_source.dart';

@injectable
class SyncWorker {
  SyncWorker(this._database, this._remoteDataSource);

  final AppDatabase _database;
  final RemoteDataSource _remoteDataSource;

  Future<void> sync() async {
    log('Starting SyncWorker execution...');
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

    final changes = await _remoteDataSource.pullChanges(
      DateTime.now().subtract(const Duration(days: 1)),
    );
    log('Pull completed successfully: ${changes['serverTimestamp']}');
  }
}
