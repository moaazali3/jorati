import 'package:drift/drift.dart' as drift;
import 'package:medication_reminder/core/database/database.dart';

Future<void> recordDoseIntake(
  AppDatabase database, {
  required String eventId,
  required String medicationId,
  required double doseAmount,
  required DateTime takenAt,
  required String source,
}) async {
  final intakeQuery = database.select(database.intakeRecordsTable)
    ..where((record) => record.doseEventId.equals(eventId));
  if (await intakeQuery.getSingleOrNull() != null) return;

  await database
      .into(database.intakeRecordsTable)
      .insert(
        IntakeRecordsTableCompanion.insert(
          id: 'intake_$eventId',
          doseEventId: eventId,
          takenAt: takenAt,
          amountTaken: doseAmount,
          source: source,
        ),
      );

  final inventoryQuery = database.select(database.inventoriesTable)
    ..where((inventory) => inventory.medicationId.equals(medicationId));
  final inventory = await inventoryQuery.getSingleOrNull();
  if (inventory == null || inventory.currentQuantity <= 0) return;

  final quantityUsed = inventory.currentQuantity > doseAmount
      ? doseAmount
      : inventory.currentQuantity;
  await (database.update(
    database.inventoriesTable,
  )..where((item) => item.medicationId.equals(medicationId))).write(
    InventoriesTableCompanion(
      currentQuantity: drift.Value(inventory.currentQuantity - quantityUsed),
    ),
  );
  await database
      .into(database.inventoryLogsTable)
      .insert(
        InventoryLogsTableCompanion.insert(
          id: '${source}_${eventId}_$takenAt',
          medicationId: medicationId,
          changedQuantity: -quantityUsed,
          type: 'DOSE_TAKEN',
          createdAt: takenAt,
        ),
      );
}
