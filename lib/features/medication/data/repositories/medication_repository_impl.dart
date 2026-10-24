import 'dart:convert';
import 'dart:developer';

import 'package:drift/drift.dart' as drift;
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/database/database.dart';
import 'package:medication_reminder/core/error/failures.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_schedule.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart';

@LazySingleton(as: MedicationRepository)
class MedicationRepositoryImpl implements MedicationRepository {
  MedicationRepositoryImpl({required this.database});

  final AppDatabase database;

  @override
  Future<Either<Failure, List<Medication>>> getMedications() async {
    try {
      final items = await database.select(database.medicationsTable).get();
      final medications = items
          .map(
            (row) => Medication(
              id: row.id,
              name: row.name,
              form: row.form,
              strength: row.strength,
              doseAmount: row.doseAmount,
              doseUnit: row.doseUnit,
              notes: row.notes,
              instructions: row.instructions,
              colorTag: row.colorTag,
              photoPath: row.photoPath,
              isCritical: row.isCritical,
              isActive: row.isActive,
              startDate: row.startDate,
              endDate: row.endDate,
              createdAt: row.createdAt,
              updatedAt: row.updatedAt,
              deletedAt: row.deletedAt,
            ),
          )
          .toList();
      return Right(medications);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Medication>> getMedication(String id) async {
    try {
      final query = database.select(database.medicationsTable)
        ..where((t) => t.id.equals(id));
      final row = await query.getSingle();
      return Right(
        Medication(
          id: row.id,
          name: row.name,
          form: row.form,
          strength: row.strength,
          doseAmount: row.doseAmount,
          doseUnit: row.doseUnit,
          notes: row.notes,
          instructions: row.instructions,
          colorTag: row.colorTag,
          photoPath: row.photoPath,
          isCritical: row.isCritical,
          isActive: row.isActive,
          startDate: row.startDate,
          endDate: row.endDate,
          createdAt: row.createdAt,
          updatedAt: row.updatedAt,
          deletedAt: row.deletedAt,
        ),
      );
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveMedication(
    Medication medication,
    DoseSchedule schedule, {
    double? stockQuantity,
    double? lowStockThreshold,
  }) async {
    try {
      await database.transaction(() async {
        // 1. Insert or Update MedicationsTable
        await database
            .into(database.medicationsTable)
            .insertOnConflictUpdate(
              MedicationsTableCompanion.insert(
                id: medication.id,
                name: medication.name,
                form: medication.form,
                strength: medication.strength,
                doseAmount: medication.doseAmount,
                doseUnit: medication.doseUnit,
                startDate: medication.startDate,
                createdAt: medication.createdAt,
                updatedAt: medication.updatedAt,
                notes: drift.Value(medication.notes),
                instructions: drift.Value(medication.instructions),
                colorTag: drift.Value(medication.colorTag),
                photoPath: drift.Value(medication.photoPath),
                isCritical: drift.Value(medication.isCritical),
                isActive: drift.Value(medication.isActive),
                endDate: drift.Value(medication.endDate),
                deletedAt: drift.Value(medication.deletedAt),
              ),
            );

        // 2. Serialize DoseSchedule and Insert or Update DoseSchedulesTable
        final scheduleType = schedule.map(
          dailyTimes: (_) => 'dailyTimes',
          specificWeekdays: (_) => 'specificWeekdays',
          everyXHours: (_) => 'everyXHours',
          everyXDays: (_) => 'everyXDays',
          cyclePattern: (_) => 'cyclePattern',
          asNeeded: (_) => 'asNeeded',
          selectedDates: (_) => 'selectedDates',
        );

        List<String>? timesOfDay;
        List<int>? weekdays;
        var customOccurrences = <DateTime>[];
        int? hours;
        int? days;
        int? daysOn;
        int? daysOff;
        int? minHoursBetweenDoses;

        schedule.when(
          dailyTimes:
              (
                tzId,
                sDate,
                gMin,
                sMin,
                rMin,
                mRep,
                tOfDay,
                additionalOccurrences,
                eDate,
                tDoses,
              ) {
                timesOfDay = tOfDay;
                customOccurrences = additionalOccurrences;
              },
          specificWeekdays:
              (
                tzId,
                sDate,
                gMin,
                sMin,
                rMin,
                mRep,
                wDays,
                tOfDay,
                additionalOccurrences,
                eDate,
                tDoses,
              ) {
                weekdays = wDays;
                timesOfDay = tOfDay;
                customOccurrences = additionalOccurrences;
              },
          everyXHours:
              (
                tzId,
                sDate,
                gMin,
                sMin,
                rMin,
                mRep,
                hrs,
                additionalOccurrences,
                eDate,
                tDoses,
              ) {
                hours = hrs;
                customOccurrences = additionalOccurrences;
              },
          everyXDays:
              (
                tzId,
                sDate,
                gMin,
                sMin,
                rMin,
                mRep,
                dys,
                tOfDay,
                additionalOccurrences,
                eDate,
                tDoses,
              ) {
                days = dys;
                timesOfDay = tOfDay;
                customOccurrences = additionalOccurrences;
              },
          cyclePattern:
              (
                tzId,
                sDate,
                gMin,
                sMin,
                rMin,
                mRep,
                dOn,
                dOff,
                tOfDay,
                additionalOccurrences,
                eDate,
                tDoses,
              ) {
                daysOn = dOn;
                daysOff = dOff;
                timesOfDay = tOfDay;
                customOccurrences = additionalOccurrences;
              },
          asNeeded:
              (
                tzId,
                sDate,
                gMin,
                sMin,
                rMin,
                mRep,
                minHrs,
                additionalOccurrences,
                eDate,
                tDoses,
              ) {
                minHoursBetweenDoses = minHrs;
                customOccurrences = additionalOccurrences;
              },
          selectedDates:
              (
                tzId,
                sDate,
                gMin,
                sMin,
                rMin,
                mRep,
                occurrences,
                eDate,
                tDoses,
              ) {
                customOccurrences = occurrences;
              },
        );

        await database
            .into(database.doseSchedulesTable)
            .insertOnConflictUpdate(
              DoseSchedulesTableCompanion.insert(
                medicationId: medication.id,
                scheduleType: scheduleType,
                timezoneId: schedule.timezoneId,
                startDate: schedule.startDate,
                graceMinutes: schedule.graceMinutes,
                snoozeMinutes: schedule.snoozeMinutes,
                repeatEveryMinutes: schedule.repeatEveryMinutes,
                maxRepeats: schedule.maxRepeats,
                endDate: drift.Value(schedule.endDate),
                totalDoses: drift.Value(schedule.totalDoses),
                timesOfDayJson: drift.Value(
                  timesOfDay != null ? jsonEncode(timesOfDay) : null,
                ),
                customDatesJson: drift.Value(
                  jsonEncode(
                    customOccurrences
                        .map((occurrence) => occurrence.toIso8601String())
                        .toList(),
                  ),
                ),
                weekdaysJson: drift.Value(
                  weekdays != null ? jsonEncode(weekdays) : null,
                ),
                hours: drift.Value(hours),
                days: drift.Value(days),
                daysOn: drift.Value(daysOn),
                daysOff: drift.Value(daysOff),
                minHoursBetweenDoses: drift.Value(minHoursBetweenDoses),
              ),
            );

        // 3. Stock Inventory
        if (stockQuantity != null) {
          await database
              .into(database.inventoriesTable)
              .insertOnConflictUpdate(
                InventoriesTableCompanion.insert(
                  medicationId: medication.id,
                  currentQuantity: stockQuantity,
                  unit: medication.doseUnit,
                  lowStockThreshold: lowStockThreshold ?? 5.0,
                ),
              );
        }

        // 4. Enqueue Sync Outbox Item
        await database
            .into(database.syncOutboxTable)
            .insertOnConflictUpdate(
              SyncOutboxTableCompanion.insert(
                id: 'sync_${medication.id}_${DateTime.now().millisecondsSinceEpoch}',
                entityType: 'medication',
                entityId: medication.id,
                operation: 'UPSERT',
                payloadJson: jsonEncode(medication.toJson()),
                createdAt: DateTime.now(),
              ),
            );
      });

      // 5. Trigger Alarm Planning
      try {
        await getIt<ReminderPlanner>().plan(DateTime.now());
      } on Exception catch (e) {
        log('ReminderPlanner planning exception: $e');
      }

      return const Right(unit);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateMedication(Medication medication) async {
    try {
      final query = database.update(database.medicationsTable)
        ..where((t) => t.id.equals(medication.id));
      await query.write(
        MedicationsTableCompanion(
          name: drift.Value(medication.name),
          form: drift.Value(medication.form),
          strength: drift.Value(medication.strength),
          doseAmount: drift.Value(medication.doseAmount),
          doseUnit: drift.Value(medication.doseUnit),
          startDate: drift.Value(medication.startDate),
          updatedAt: drift.Value(medication.updatedAt),
          notes: drift.Value(medication.notes),
          instructions: drift.Value(medication.instructions),
          colorTag: drift.Value(medication.colorTag),
          photoPath: drift.Value(medication.photoPath),
          isCritical: drift.Value(medication.isCritical),
          isActive: drift.Value(medication.isActive),
          endDate: drift.Value(medication.endDate),
        ),
      );
      return const Right(unit);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteMedication(String id) async {
    try {
      final eventsQuery = database.select(database.doseEventsTable)
        ..where((event) => event.medicationId.equals(id));
      final events = await eventsQuery.get();
      final notificationService = getIt<NotificationService>();
      for (final event in events) {
        final notificationId = event.notificationId;
        if (notificationId != null) {
          await notificationService.cancelNotification(notificationId);
        }
      }

      await database.transaction(() async {
        final queryM = database.delete(database.medicationsTable)
          ..where((t) => t.id.equals(id));
        await queryM.go();

        final queryS = database.delete(database.doseSchedulesTable)
          ..where((t) => t.medicationId.equals(id));
        await queryS.go();

        final queryI = database.delete(database.inventoriesTable)
          ..where((t) => t.medicationId.equals(id));
        await queryI.go();

        final queryE = database.delete(database.doseEventsTable)
          ..where((t) => t.medicationId.equals(id));
        await queryE.go();
      });
      return const Right(unit);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DoseSchedule?>> getScheduleForMedication(
    String id,
  ) async {
    try {
      final query = database.select(database.doseSchedulesTable)
        ..where((t) => t.medicationId.equals(id));
      final row = await query.getSingleOrNull();
      if (row == null) return const Right(null);

      final timesOfDay = row.timesOfDayJson != null
          ? (jsonDecode(row.timesOfDayJson!) as List).cast<String>()
          : <String>[];
      final weekdays = row.weekdaysJson != null
          ? (jsonDecode(row.weekdaysJson!) as List).cast<int>()
          : <int>[];
      final customOccurrences = row.customDatesJson != null
          ? (jsonDecode(row.customDatesJson!) as List)
                .map((value) => DateTime.parse(value as String))
                .toList()
          : <DateTime>[];

      final DoseSchedule schedule;
      switch (row.scheduleType) {
        case 'dailyTimes':
          schedule = DoseSchedule.dailyTimes(
            timezoneId: row.timezoneId,
            startDate: row.startDate,
            endDate: row.endDate,
            totalDoses: row.totalDoses,
            graceMinutes: row.graceMinutes,
            snoozeMinutes: row.snoozeMinutes,
            repeatEveryMinutes: row.repeatEveryMinutes,
            maxRepeats: row.maxRepeats,
            timesOfDay: timesOfDay,
            additionalOccurrences: customOccurrences,
          );
        case 'specificWeekdays':
          schedule = DoseSchedule.specificWeekdays(
            timezoneId: row.timezoneId,
            startDate: row.startDate,
            endDate: row.endDate,
            totalDoses: row.totalDoses,
            graceMinutes: row.graceMinutes,
            snoozeMinutes: row.snoozeMinutes,
            repeatEveryMinutes: row.repeatEveryMinutes,
            maxRepeats: row.maxRepeats,
            weekdays: weekdays,
            timesOfDay: timesOfDay,
            additionalOccurrences: customOccurrences,
          );
        case 'everyXHours':
          schedule = DoseSchedule.everyXHours(
            timezoneId: row.timezoneId,
            startDate: row.startDate,
            endDate: row.endDate,
            totalDoses: row.totalDoses,
            graceMinutes: row.graceMinutes,
            snoozeMinutes: row.snoozeMinutes,
            repeatEveryMinutes: row.repeatEveryMinutes,
            maxRepeats: row.maxRepeats,
            hours: row.hours ?? 8,
            additionalOccurrences: customOccurrences,
          );
        case 'everyXDays':
          schedule = DoseSchedule.everyXDays(
            timezoneId: row.timezoneId,
            startDate: row.startDate,
            endDate: row.endDate,
            totalDoses: row.totalDoses,
            graceMinutes: row.graceMinutes,
            snoozeMinutes: row.snoozeMinutes,
            repeatEveryMinutes: row.repeatEveryMinutes,
            maxRepeats: row.maxRepeats,
            days: row.days ?? 1,
            timesOfDay: timesOfDay,
            additionalOccurrences: customOccurrences,
          );
        case 'cyclePattern':
          schedule = DoseSchedule.cyclePattern(
            timezoneId: row.timezoneId,
            startDate: row.startDate,
            endDate: row.endDate,
            totalDoses: row.totalDoses,
            graceMinutes: row.graceMinutes,
            snoozeMinutes: row.snoozeMinutes,
            repeatEveryMinutes: row.repeatEveryMinutes,
            maxRepeats: row.maxRepeats,
            daysOn: row.daysOn ?? 21,
            daysOff: row.daysOff ?? 7,
            timesOfDay: timesOfDay,
            additionalOccurrences: customOccurrences,
          );
        case 'asNeeded':
          schedule = DoseSchedule.asNeeded(
            timezoneId: row.timezoneId,
            startDate: row.startDate,
            endDate: row.endDate,
            totalDoses: row.totalDoses,
            graceMinutes: row.graceMinutes,
            snoozeMinutes: row.snoozeMinutes,
            repeatEveryMinutes: row.repeatEveryMinutes,
            maxRepeats: row.maxRepeats,
            minHoursBetweenDoses: row.minHoursBetweenDoses ?? 4,
            additionalOccurrences: customOccurrences,
          );
        case 'selectedDates':
          schedule = DoseSchedule.selectedDates(
            timezoneId: row.timezoneId,
            startDate: row.startDate,
            endDate: row.endDate,
            totalDoses: row.totalDoses,
            graceMinutes: row.graceMinutes,
            snoozeMinutes: row.snoozeMinutes,
            repeatEveryMinutes: row.repeatEveryMinutes,
            maxRepeats: row.maxRepeats,
            occurrences: customOccurrences,
          );
        default:
          throw FormatException('Unknown schedule type: ${row.scheduleType}');
      }
      return Right(schedule);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>?>> getInventoryForMedication(
    String id,
  ) async {
    try {
      final query = database.select(database.inventoriesTable)
        ..where((t) => t.medicationId.equals(id));
      final row = await query.getSingleOrNull();
      if (row == null) return const Right(null);
      return Right({
        'medicationId': row.medicationId,
        'currentQuantity': row.currentQuantity,
        'unit': row.unit,
        'lowStockThreshold': row.lowStockThreshold,
      });
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateInventoryStock(
    String medicationId,
    double newQuantity,
    double lowStockThreshold,
  ) async {
    try {
      final queryM = database.select(database.medicationsTable)
        ..where((t) => t.id.equals(medicationId));
      final med = await queryM.getSingleOrNull();
      final unitName = med?.doseUnit ?? 'pills';

      await database
          .into(database.inventoriesTable)
          .insertOnConflictUpdate(
            InventoriesTableCompanion.insert(
              medicationId: medicationId,
              currentQuantity: newQuantity,
              unit: unitName,
              lowStockThreshold: lowStockThreshold,
            ),
          );

      await database
          .into(database.inventoryLogsTable)
          .insert(
            InventoryLogsTableCompanion.insert(
              id: 'log_${DateTime.now().millisecondsSinceEpoch}',
              medicationId: medicationId,
              changedQuantity: newQuantity,
              type: 'ADJUSTMENT',
              createdAt: DateTime.now(),
            ),
          );

      return const Right(unit);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>>
  getAllInventories() async {
    try {
      final query = database.select(database.inventoriesTable).join([
        drift.innerJoin(
          database.medicationsTable,
          database.medicationsTable.id.equalsExp(
            database.inventoriesTable.medicationId,
          ),
        ),
      ]);
      final rows = await query.get();
      final list = rows.map((row) {
        final inv = row.readTable(database.inventoriesTable);
        final med = row.readTable(database.medicationsTable);
        return {
          'medicationId': inv.medicationId,
          'medicationName': med.name,
          'currentQuantity': inv.currentQuantity,
          'unit': inv.unit,
          'lowStockThreshold': inv.lowStockThreshold,
        };
      }).toList();
      return Right(list);
    } on Exception catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
