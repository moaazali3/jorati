import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:medication_reminder/core/database/tables.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

@singleton
@DriftDatabase(
  tables: [
    MedicationsTable,
    DoseSchedulesTable,
    DoseEventsTable,
    IntakeRecordsTable,
    InventoriesTable,
    InventoryLogsTable,
    SyncOutboxTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
      },
      onUpgrade: (m, from, to) async {
        if (from < 2) {
          await m.addColumn(
            doseSchedulesTable,
            doseSchedulesTable.customDatesJson,
          );
        }
      },
      beforeOpen: (details) async {
        await customStatement('PRAGMA foreign_keys = ON');
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'app_database.sqlite'));

    if (!kIsWeb && Platform.isAndroid) {
      return NativeDatabase.createInBackground(
        file,
        setup: (rawDb) {
          rawDb
            ..execute("PRAGMA key = 'secret_encryption_key';")
            ..execute('PRAGMA journal_mode=WAL;');
        },
      );
    } else {
      return NativeDatabase(
        file,
        setup: (rawDb) {
          rawDb.execute('PRAGMA journal_mode=WAL;');
        },
      );
    }
  });
}
