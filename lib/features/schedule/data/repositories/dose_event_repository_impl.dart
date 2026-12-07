import 'package:drift/drift.dart' as drift;
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:medication_reminder/core/database/database.dart';
import 'package:medication_reminder/core/database/dose_intake_recorder.dart';
import 'package:medication_reminder/core/error/failures.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';

@LazySingleton(as: DoseEventRepository)
class DoseEventRepositoryImpl implements DoseEventRepository {
  DoseEventRepositoryImpl({required this.database});

  final AppDatabase database;

  /// A dose marked as taken can only be changed to another status
  /// within this window after it was resolved. Outside the window the
  /// change is rejected, so a taken dose cannot be silently rewritten
  /// long after the fact (e.g. by a stale alarm screen).
  static const takenRevertWindow = Duration(minutes: 10);

  /// Fallback grace period (in minutes) used to decide that a pending
  /// dose was missed when its medication has no schedule, or the
  /// schedule carries an invalid grace value. Matches the 30-minute
  /// grace used when schedules are created.
  static const defaultGraceMinutes = 30;

  @override
  Future<Either<Failure, List<DoseEvent>>> getEventsForDateRange(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final query = database.select(database.doseEventsTable)
        ..where((t) => t.scheduledAt.isBetweenValues(start, end));
      final items = await query.get();

      final events = items
          .map(
            (row) => DoseEvent(
              id: row.id,
              medicationId: row.medicationId,
              scheduledAt: row.scheduledAt,
              localWallClock: row.localWallClock,
              timezoneId: row.timezoneId,
              status: EventStatus.values.firstWhere(
                (e) => e.toString().split('.').last == row.status,
                orElse: () => EventStatus.pending,
              ),
              notificationId: row.notificationId,
              resolvedAt: row.resolvedAt,
              resolvedBy: row.resolvedBy,
            ),
          )
          .toList();
      return Right(events);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveEvent(DoseEvent event) async {
    try {
      await database
          .into(database.doseEventsTable)
          .insertOnConflictUpdate(
            DoseEventsTableCompanion.insert(
              id: event.id,
              medicationId: event.medicationId,
              scheduledAt: event.scheduledAt,
              localWallClock: event.localWallClock,
              timezoneId: event.timezoneId,
              status: event.status.toString().split('.').last,
              notificationId: drift.Value(event.notificationId),
              resolvedAt: drift.Value(event.resolvedAt),
              resolvedBy: drift.Value(event.resolvedBy),
            ),
          );
      return const Right(unit);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteEvent(String id) async {
    try {
      await (database.delete(
        database.doseEventsTable,
      )..where((event) => event.id.equals(id))).go();
      return const Right(unit);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveEvents(List<DoseEvent> events) async {
    try {
      await database.transaction(() async {
        for (final event in events) {
          await database
              .into(database.doseEventsTable)
              .insert(
                DoseEventsTableCompanion.insert(
                  id: event.id,
                  medicationId: event.medicationId,
                  scheduledAt: event.scheduledAt,
                  localWallClock: event.localWallClock,
                  timezoneId: event.timezoneId,
                  status: event.status.toString().split('.').last,
                  notificationId: drift.Value(event.notificationId),
                  resolvedAt: drift.Value(event.resolvedAt),
                  resolvedBy: drift.Value(event.resolvedBy),
                ),
                mode: drift.InsertMode.insertOrIgnore,
              );
        }
      });
      return const Right(unit);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateEventStatus(
    String id,
    EventStatus status, {
    DateTime? resolvedAt,
    String? resolvedBy,
  }) async {
    try {
      await database.transaction(() async {
        final eventQuery = database.select(database.doseEventsTable)
          ..where((event) => event.id.equals(id));
        final event = await eventQuery.getSingleOrNull();
        if (event == null) {
          throw Exception('Dose event $id does not exist');
        }
        if (event.status == 'taken' && status != EventStatus.taken) {
          // Reverting a taken dose is allowed only shortly after it was
          // resolved (an accidental tap); outside that window the dose
          // stays taken. Reverting also undoes the stock deduction
          // made when the dose was recorded as taken.
          final resolved = resolvedAt ?? DateTime.now();
          final markedAt = event.resolvedAt;
          if (markedAt == null ||
              resolved.difference(markedAt) > takenRevertWindow) {
            throw Exception(
              'A taken dose can only be changed within '
              '${takenRevertWindow.inMinutes} minutes of being marked taken',
            );
          }
          await _reverseDoseIntake(event.id, event.medicationId, resolved);
        }

        if (status == EventStatus.taken && event.status != 'taken') {
          final medicationQuery = database.select(database.medicationsTable)
            ..where((medication) => medication.id.equals(event.medicationId));
          final medication = await medicationQuery.getSingleOrNull();
          if (medication == null) {
            throw Exception('Medication not found for dose event $id');
          }
          await recordDoseIntake(
            database,
            eventId: event.id,
            medicationId: medication.id,
            doseAmount: medication.doseAmount,
            takenAt: resolvedAt ?? DateTime.now(),
            source: 'app',
          );
        }

        final query = database.update(database.doseEventsTable)
          ..where((doseEvent) => doseEvent.id.equals(id));
        await query.write(
          DoseEventsTableCompanion(
            status: drift.Value(status.toString().split('.').last),
            resolvedAt: drift.Value(resolvedAt),
            resolvedBy: drift.Value(resolvedBy),
          ),
        );
      });
      return const Right(unit);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  /// Undoes the intake recorded by [recordDoseIntake] for a dose event:
  /// deletes the intake record and restores the stock that was deducted,
  /// with a compensating inventory log entry. Must be called inside the
  /// same transaction as the status change so the two stay consistent.
  Future<void> _reverseDoseIntake(
    String eventId,
    String medicationId,
    DateTime now,
  ) async {
    final intakeQuery = database.select(database.intakeRecordsTable)
      ..where((record) => record.doseEventId.equals(eventId));
    final intake = await intakeQuery.getSingleOrNull();
    if (intake == null) return;

    await (database.delete(
      database.intakeRecordsTable,
    )..where((record) => record.doseEventId.equals(eventId))).go();

    // The intake log id embeds the event id
    // ('${source}_${eventId}_$takenAt'), so the DOSE_TAKEN entries for
    // this event carry the exact quantity that was deducted.
    final logsQuery = database.select(database.inventoryLogsTable)
      ..where(
        (log) =>
            log.medicationId.equals(medicationId) &
            log.type.equals('DOSE_TAKEN'),
      );
    final logs = await logsQuery.get();
    var quantityUsed = 0.0;
    for (final log in logs) {
      if (log.id.contains(eventId)) quantityUsed += -log.changedQuantity;
    }
    if (quantityUsed <= 0) return;

    final inventoryQuery = database.select(database.inventoriesTable)
      ..where((item) => item.medicationId.equals(medicationId));
    final inventory = await inventoryQuery.getSingleOrNull();
    if (inventory == null) return;

    await (database.update(
      database.inventoriesTable,
    )..where((item) => item.medicationId.equals(medicationId))).write(
      InventoriesTableCompanion(
        currentQuantity: drift.Value(
          inventory.currentQuantity + quantityUsed,
        ),
      ),
    );
    await database
        .into(database.inventoryLogsTable)
        .insert(
          InventoryLogsTableCompanion.insert(
            id: 'revert_${eventId}_${now.millisecondsSinceEpoch}',
            medicationId: medicationId,
            changedQuantity: quantityUsed,
            type: 'DOSE_REVERTED',
            createdAt: now,
          ),
        );
  }

  @override
  Future<Either<Failure, List<DoseEvent>>> markOverdueEventsMissed({
    DateTime? now,
  }) async {
    final currentTime = now ?? DateTime.now();
    try {
      final missed = <DoseEvent>[];
      await database.transaction(() async {
        final schedules = await database
            .select(database.doseSchedulesTable)
            .get();
        final graceByMedication = <String, int>{
          for (final schedule in schedules)
            schedule.medicationId: schedule.graceMinutes,
        };

        final pendingQuery = database.select(database.doseEventsTable)
          ..where((event) => event.status.equals('pending'));
        final pending = await pendingQuery.get();
        for (final row in pending) {
          // Only pending doses can become missed: a snoozed dose still
          // has a live reminder, and resolved doses are final.
          final grace = graceByMedication[row.medicationId] ??
              defaultGraceMinutes;
          final effectiveGrace = grace > 0 ? grace : defaultGraceMinutes;
          final deadline = row.scheduledAt.add(
            Duration(minutes: effectiveGrace),
          );
          if (!currentTime.isAfter(deadline)) continue;

          await (database.update(
            database.doseEventsTable,
          )..where((event) => event.id.equals(row.id))).write(
            DoseEventsTableCompanion(
              status: const drift.Value('missed'),
              resolvedAt: drift.Value(currentTime),
              resolvedBy: const drift.Value('system'),
            ),
          );
          missed.add(
            DoseEvent(
              id: row.id,
              medicationId: row.medicationId,
              scheduledAt: row.scheduledAt,
              localWallClock: row.localWallClock,
              timezoneId: row.timezoneId,
              status: EventStatus.missed,
              notificationId: row.notificationId,
              resolvedAt: currentTime,
              resolvedBy: 'system',
            ),
          );
        }
      });
      return Right(missed);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
