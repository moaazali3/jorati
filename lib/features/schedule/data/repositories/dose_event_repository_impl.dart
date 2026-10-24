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
          throw Exception('A taken dose cannot be changed to another status');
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
}
