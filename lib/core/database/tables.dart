import 'package:drift/drift.dart';

class MedicationsTable extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get form => text()();
  TextColumn get strength => text()();
  RealColumn get doseAmount => real()();
  TextColumn get doseUnit => text()();
  TextColumn get notes => text().nullable()();
  TextColumn get instructions => text().nullable()();
  TextColumn get colorTag => text().nullable()();
  TextColumn get photoPath => text().nullable()();
  BoolColumn get isCritical => boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class DoseSchedulesTable extends Table {
  TextColumn get medicationId => text()(); // foreign key, but manual mapping
  TextColumn get scheduleType =>
      text()(); // e.g. 'dailyTimes', 'specificWeekdays', etc.
  TextColumn get timezoneId => text()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  IntColumn get totalDoses => integer().nullable()();
  IntColumn get graceMinutes => integer()();
  IntColumn get snoozeMinutes => integer()();
  IntColumn get repeatEveryMinutes => integer()();
  IntColumn get maxRepeats => integer()();

  // Storing list data as JSON strings
  TextColumn get timesOfDayJson => text().nullable()();
  TextColumn get customDatesJson => text().nullable()();
  TextColumn get weekdaysJson => text().nullable()();
  IntColumn get hours => integer().nullable()();
  IntColumn get days => integer().nullable()();
  IntColumn get daysOn => integer().nullable()();
  IntColumn get daysOff => integer().nullable()();
  IntColumn get minHoursBetweenDoses => integer().nullable()();

  @override
  Set<Column> get primaryKey => {medicationId}; // One schedule per medication for now
}

class DoseEventsTable extends Table {
  TextColumn get id => text()();
  TextColumn get medicationId => text()();
  DateTimeColumn get scheduledAt => dateTime()();
  TextColumn get localWallClock => text()();
  TextColumn get timezoneId => text()();
  TextColumn get status => text()(); // pending, taken, skipped, missed, snoozed
  IntColumn get notificationId => integer().nullable()();
  DateTimeColumn get resolvedAt => dateTime().nullable()();
  TextColumn get resolvedBy => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class IntakeRecordsTable extends Table {
  TextColumn get id => text()();
  TextColumn get doseEventId => text()();
  DateTimeColumn get takenAt => dateTime()();
  RealColumn get amountTaken => real()();
  TextColumn get note => text().nullable()();
  TextColumn get source => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class InventoriesTable extends Table {
  TextColumn get medicationId => text()();
  RealColumn get currentQuantity => real()();
  TextColumn get unit => text()();
  RealColumn get lowStockThreshold => real()();
  DateTimeColumn get refillReminderTime => dateTime().nullable()();
  DateTimeColumn get expiryDate => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {medicationId};
}

class InventoryLogsTable extends Table {
  TextColumn get id => text()();
  TextColumn get medicationId => text()();
  RealColumn get changedQuantity => real()();
  TextColumn get type => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class SyncOutboxTable extends Table {
  TextColumn get id => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get operation => text()();
  TextColumn get payloadJson => text()();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
