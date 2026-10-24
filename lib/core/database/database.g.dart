// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $MedicationsTableTable extends MedicationsTable
    with TableInfo<$MedicationsTableTable, MedicationsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _formMeta = const VerificationMeta('form');
  @override
  late final GeneratedColumn<String> form = GeneratedColumn<String>(
      'form', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _strengthMeta =
      const VerificationMeta('strength');
  @override
  late final GeneratedColumn<String> strength = GeneratedColumn<String>(
      'strength', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _doseAmountMeta =
      const VerificationMeta('doseAmount');
  @override
  late final GeneratedColumn<double> doseAmount = GeneratedColumn<double>(
      'dose_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _doseUnitMeta =
      const VerificationMeta('doseUnit');
  @override
  late final GeneratedColumn<String> doseUnit = GeneratedColumn<String>(
      'dose_unit', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _instructionsMeta =
      const VerificationMeta('instructions');
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
      'instructions', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _colorTagMeta =
      const VerificationMeta('colorTag');
  @override
  late final GeneratedColumn<String> colorTag = GeneratedColumn<String>(
      'color_tag', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _photoPathMeta =
      const VerificationMeta('photoPath');
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
      'photo_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isCriticalMeta =
      const VerificationMeta('isCritical');
  @override
  late final GeneratedColumn<bool> isCritical = GeneratedColumn<bool>(
      'is_critical', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_critical" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
      'end_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        form,
        strength,
        doseAmount,
        doseUnit,
        notes,
        instructions,
        colorTag,
        photoPath,
        isCritical,
        isActive,
        startDate,
        endDate,
        createdAt,
        updatedAt,
        deletedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medications_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<MedicationsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('form')) {
      context.handle(
          _formMeta, form.isAcceptableOrUnknown(data['form']!, _formMeta));
    } else if (isInserting) {
      context.missing(_formMeta);
    }
    if (data.containsKey('strength')) {
      context.handle(_strengthMeta,
          strength.isAcceptableOrUnknown(data['strength']!, _strengthMeta));
    } else if (isInserting) {
      context.missing(_strengthMeta);
    }
    if (data.containsKey('dose_amount')) {
      context.handle(
          _doseAmountMeta,
          doseAmount.isAcceptableOrUnknown(
              data['dose_amount']!, _doseAmountMeta));
    } else if (isInserting) {
      context.missing(_doseAmountMeta);
    }
    if (data.containsKey('dose_unit')) {
      context.handle(_doseUnitMeta,
          doseUnit.isAcceptableOrUnknown(data['dose_unit']!, _doseUnitMeta));
    } else if (isInserting) {
      context.missing(_doseUnitMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('instructions')) {
      context.handle(
          _instructionsMeta,
          instructions.isAcceptableOrUnknown(
              data['instructions']!, _instructionsMeta));
    }
    if (data.containsKey('color_tag')) {
      context.handle(_colorTagMeta,
          colorTag.isAcceptableOrUnknown(data['color_tag']!, _colorTagMeta));
    }
    if (data.containsKey('photo_path')) {
      context.handle(_photoPathMeta,
          photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta));
    }
    if (data.containsKey('is_critical')) {
      context.handle(
          _isCriticalMeta,
          isCritical.isAcceptableOrUnknown(
              data['is_critical']!, _isCriticalMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      form: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}form'])!,
      strength: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}strength'])!,
      doseAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}dose_amount'])!,
      doseUnit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}dose_unit'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      instructions: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}instructions']),
      colorTag: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color_tag']),
      photoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_path']),
      isCritical: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_critical'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_date']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
    );
  }

  @override
  $MedicationsTableTable createAlias(String alias) {
    return $MedicationsTableTable(attachedDatabase, alias);
  }
}

class MedicationsTableData extends DataClass
    implements Insertable<MedicationsTableData> {
  final String id;
  final String name;
  final String form;
  final String strength;
  final double doseAmount;
  final String doseUnit;
  final String? notes;
  final String? instructions;
  final String? colorTag;
  final String? photoPath;
  final bool isCritical;
  final bool isActive;
  final DateTime startDate;
  final DateTime? endDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const MedicationsTableData(
      {required this.id,
      required this.name,
      required this.form,
      required this.strength,
      required this.doseAmount,
      required this.doseUnit,
      this.notes,
      this.instructions,
      this.colorTag,
      this.photoPath,
      required this.isCritical,
      required this.isActive,
      required this.startDate,
      this.endDate,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['form'] = Variable<String>(form);
    map['strength'] = Variable<String>(strength);
    map['dose_amount'] = Variable<double>(doseAmount);
    map['dose_unit'] = Variable<String>(doseUnit);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || instructions != null) {
      map['instructions'] = Variable<String>(instructions);
    }
    if (!nullToAbsent || colorTag != null) {
      map['color_tag'] = Variable<String>(colorTag);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['is_critical'] = Variable<bool>(isCritical);
    map['is_active'] = Variable<bool>(isActive);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  MedicationsTableCompanion toCompanion(bool nullToAbsent) {
    return MedicationsTableCompanion(
      id: Value(id),
      name: Value(name),
      form: Value(form),
      strength: Value(strength),
      doseAmount: Value(doseAmount),
      doseUnit: Value(doseUnit),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      instructions: instructions == null && nullToAbsent
          ? const Value.absent()
          : Value(instructions),
      colorTag: colorTag == null && nullToAbsent
          ? const Value.absent()
          : Value(colorTag),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      isCritical: Value(isCritical),
      isActive: Value(isActive),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory MedicationsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationsTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      form: serializer.fromJson<String>(json['form']),
      strength: serializer.fromJson<String>(json['strength']),
      doseAmount: serializer.fromJson<double>(json['doseAmount']),
      doseUnit: serializer.fromJson<String>(json['doseUnit']),
      notes: serializer.fromJson<String?>(json['notes']),
      instructions: serializer.fromJson<String?>(json['instructions']),
      colorTag: serializer.fromJson<String?>(json['colorTag']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      isCritical: serializer.fromJson<bool>(json['isCritical']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'form': serializer.toJson<String>(form),
      'strength': serializer.toJson<String>(strength),
      'doseAmount': serializer.toJson<double>(doseAmount),
      'doseUnit': serializer.toJson<String>(doseUnit),
      'notes': serializer.toJson<String?>(notes),
      'instructions': serializer.toJson<String?>(instructions),
      'colorTag': serializer.toJson<String?>(colorTag),
      'photoPath': serializer.toJson<String?>(photoPath),
      'isCritical': serializer.toJson<bool>(isCritical),
      'isActive': serializer.toJson<bool>(isActive),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  MedicationsTableData copyWith(
          {String? id,
          String? name,
          String? form,
          String? strength,
          double? doseAmount,
          String? doseUnit,
          Value<String?> notes = const Value.absent(),
          Value<String?> instructions = const Value.absent(),
          Value<String?> colorTag = const Value.absent(),
          Value<String?> photoPath = const Value.absent(),
          bool? isCritical,
          bool? isActive,
          DateTime? startDate,
          Value<DateTime?> endDate = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent()}) =>
      MedicationsTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        form: form ?? this.form,
        strength: strength ?? this.strength,
        doseAmount: doseAmount ?? this.doseAmount,
        doseUnit: doseUnit ?? this.doseUnit,
        notes: notes.present ? notes.value : this.notes,
        instructions:
            instructions.present ? instructions.value : this.instructions,
        colorTag: colorTag.present ? colorTag.value : this.colorTag,
        photoPath: photoPath.present ? photoPath.value : this.photoPath,
        isCritical: isCritical ?? this.isCritical,
        isActive: isActive ?? this.isActive,
        startDate: startDate ?? this.startDate,
        endDate: endDate.present ? endDate.value : this.endDate,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
      );
  @override
  String toString() {
    return (StringBuffer('MedicationsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('form: $form, ')
          ..write('strength: $strength, ')
          ..write('doseAmount: $doseAmount, ')
          ..write('doseUnit: $doseUnit, ')
          ..write('notes: $notes, ')
          ..write('instructions: $instructions, ')
          ..write('colorTag: $colorTag, ')
          ..write('photoPath: $photoPath, ')
          ..write('isCritical: $isCritical, ')
          ..write('isActive: $isActive, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      form,
      strength,
      doseAmount,
      doseUnit,
      notes,
      instructions,
      colorTag,
      photoPath,
      isCritical,
      isActive,
      startDate,
      endDate,
      createdAt,
      updatedAt,
      deletedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.form == this.form &&
          other.strength == this.strength &&
          other.doseAmount == this.doseAmount &&
          other.doseUnit == this.doseUnit &&
          other.notes == this.notes &&
          other.instructions == this.instructions &&
          other.colorTag == this.colorTag &&
          other.photoPath == this.photoPath &&
          other.isCritical == this.isCritical &&
          other.isActive == this.isActive &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class MedicationsTableCompanion extends UpdateCompanion<MedicationsTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> form;
  final Value<String> strength;
  final Value<double> doseAmount;
  final Value<String> doseUnit;
  final Value<String?> notes;
  final Value<String?> instructions;
  final Value<String?> colorTag;
  final Value<String?> photoPath;
  final Value<bool> isCritical;
  final Value<bool> isActive;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const MedicationsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.form = const Value.absent(),
    this.strength = const Value.absent(),
    this.doseAmount = const Value.absent(),
    this.doseUnit = const Value.absent(),
    this.notes = const Value.absent(),
    this.instructions = const Value.absent(),
    this.colorTag = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.isCritical = const Value.absent(),
    this.isActive = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicationsTableCompanion.insert({
    required String id,
    required String name,
    required String form,
    required String strength,
    required double doseAmount,
    required String doseUnit,
    this.notes = const Value.absent(),
    this.instructions = const Value.absent(),
    this.colorTag = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.isCritical = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        form = Value(form),
        strength = Value(strength),
        doseAmount = Value(doseAmount),
        doseUnit = Value(doseUnit),
        startDate = Value(startDate),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<MedicationsTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? form,
    Expression<String>? strength,
    Expression<double>? doseAmount,
    Expression<String>? doseUnit,
    Expression<String>? notes,
    Expression<String>? instructions,
    Expression<String>? colorTag,
    Expression<String>? photoPath,
    Expression<bool>? isCritical,
    Expression<bool>? isActive,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (form != null) 'form': form,
      if (strength != null) 'strength': strength,
      if (doseAmount != null) 'dose_amount': doseAmount,
      if (doseUnit != null) 'dose_unit': doseUnit,
      if (notes != null) 'notes': notes,
      if (instructions != null) 'instructions': instructions,
      if (colorTag != null) 'color_tag': colorTag,
      if (photoPath != null) 'photo_path': photoPath,
      if (isCritical != null) 'is_critical': isCritical,
      if (isActive != null) 'is_active': isActive,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicationsTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? form,
      Value<String>? strength,
      Value<double>? doseAmount,
      Value<String>? doseUnit,
      Value<String?>? notes,
      Value<String?>? instructions,
      Value<String?>? colorTag,
      Value<String?>? photoPath,
      Value<bool>? isCritical,
      Value<bool>? isActive,
      Value<DateTime>? startDate,
      Value<DateTime?>? endDate,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<int>? rowid}) {
    return MedicationsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      form: form ?? this.form,
      strength: strength ?? this.strength,
      doseAmount: doseAmount ?? this.doseAmount,
      doseUnit: doseUnit ?? this.doseUnit,
      notes: notes ?? this.notes,
      instructions: instructions ?? this.instructions,
      colorTag: colorTag ?? this.colorTag,
      photoPath: photoPath ?? this.photoPath,
      isCritical: isCritical ?? this.isCritical,
      isActive: isActive ?? this.isActive,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (form.present) {
      map['form'] = Variable<String>(form.value);
    }
    if (strength.present) {
      map['strength'] = Variable<String>(strength.value);
    }
    if (doseAmount.present) {
      map['dose_amount'] = Variable<double>(doseAmount.value);
    }
    if (doseUnit.present) {
      map['dose_unit'] = Variable<String>(doseUnit.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (colorTag.present) {
      map['color_tag'] = Variable<String>(colorTag.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (isCritical.present) {
      map['is_critical'] = Variable<bool>(isCritical.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('form: $form, ')
          ..write('strength: $strength, ')
          ..write('doseAmount: $doseAmount, ')
          ..write('doseUnit: $doseUnit, ')
          ..write('notes: $notes, ')
          ..write('instructions: $instructions, ')
          ..write('colorTag: $colorTag, ')
          ..write('photoPath: $photoPath, ')
          ..write('isCritical: $isCritical, ')
          ..write('isActive: $isActive, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoseSchedulesTableTable extends DoseSchedulesTable
    with TableInfo<$DoseSchedulesTableTable, DoseSchedulesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoseSchedulesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _medicationIdMeta =
      const VerificationMeta('medicationId');
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
      'medication_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scheduleTypeMeta =
      const VerificationMeta('scheduleType');
  @override
  late final GeneratedColumn<String> scheduleType = GeneratedColumn<String>(
      'schedule_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _timezoneIdMeta =
      const VerificationMeta('timezoneId');
  @override
  late final GeneratedColumn<String> timezoneId = GeneratedColumn<String>(
      'timezone_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
      'end_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _totalDosesMeta =
      const VerificationMeta('totalDoses');
  @override
  late final GeneratedColumn<int> totalDoses = GeneratedColumn<int>(
      'total_doses', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _graceMinutesMeta =
      const VerificationMeta('graceMinutes');
  @override
  late final GeneratedColumn<int> graceMinutes = GeneratedColumn<int>(
      'grace_minutes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _snoozeMinutesMeta =
      const VerificationMeta('snoozeMinutes');
  @override
  late final GeneratedColumn<int> snoozeMinutes = GeneratedColumn<int>(
      'snooze_minutes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _repeatEveryMinutesMeta =
      const VerificationMeta('repeatEveryMinutes');
  @override
  late final GeneratedColumn<int> repeatEveryMinutes = GeneratedColumn<int>(
      'repeat_every_minutes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _maxRepeatsMeta =
      const VerificationMeta('maxRepeats');
  @override
  late final GeneratedColumn<int> maxRepeats = GeneratedColumn<int>(
      'max_repeats', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _timesOfDayJsonMeta =
      const VerificationMeta('timesOfDayJson');
  @override
  late final GeneratedColumn<String> timesOfDayJson = GeneratedColumn<String>(
      'times_of_day_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _customDatesJsonMeta =
      const VerificationMeta('customDatesJson');
  @override
  late final GeneratedColumn<String> customDatesJson = GeneratedColumn<String>(
      'custom_dates_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _weekdaysJsonMeta =
      const VerificationMeta('weekdaysJson');
  @override
  late final GeneratedColumn<String> weekdaysJson = GeneratedColumn<String>(
      'weekdays_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _hoursMeta = const VerificationMeta('hours');
  @override
  late final GeneratedColumn<int> hours = GeneratedColumn<int>(
      'hours', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _daysMeta = const VerificationMeta('days');
  @override
  late final GeneratedColumn<int> days = GeneratedColumn<int>(
      'days', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _daysOnMeta = const VerificationMeta('daysOn');
  @override
  late final GeneratedColumn<int> daysOn = GeneratedColumn<int>(
      'days_on', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _daysOffMeta =
      const VerificationMeta('daysOff');
  @override
  late final GeneratedColumn<int> daysOff = GeneratedColumn<int>(
      'days_off', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _minHoursBetweenDosesMeta =
      const VerificationMeta('minHoursBetweenDoses');
  @override
  late final GeneratedColumn<int> minHoursBetweenDoses = GeneratedColumn<int>(
      'min_hours_between_doses', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        medicationId,
        scheduleType,
        timezoneId,
        startDate,
        endDate,
        totalDoses,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        timesOfDayJson,
        customDatesJson,
        weekdaysJson,
        hours,
        days,
        daysOn,
        daysOff,
        minHoursBetweenDoses
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dose_schedules_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<DoseSchedulesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('medication_id')) {
      context.handle(
          _medicationIdMeta,
          medicationId.isAcceptableOrUnknown(
              data['medication_id']!, _medicationIdMeta));
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('schedule_type')) {
      context.handle(
          _scheduleTypeMeta,
          scheduleType.isAcceptableOrUnknown(
              data['schedule_type']!, _scheduleTypeMeta));
    } else if (isInserting) {
      context.missing(_scheduleTypeMeta);
    }
    if (data.containsKey('timezone_id')) {
      context.handle(
          _timezoneIdMeta,
          timezoneId.isAcceptableOrUnknown(
              data['timezone_id']!, _timezoneIdMeta));
    } else if (isInserting) {
      context.missing(_timezoneIdMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    }
    if (data.containsKey('total_doses')) {
      context.handle(
          _totalDosesMeta,
          totalDoses.isAcceptableOrUnknown(
              data['total_doses']!, _totalDosesMeta));
    }
    if (data.containsKey('grace_minutes')) {
      context.handle(
          _graceMinutesMeta,
          graceMinutes.isAcceptableOrUnknown(
              data['grace_minutes']!, _graceMinutesMeta));
    } else if (isInserting) {
      context.missing(_graceMinutesMeta);
    }
    if (data.containsKey('snooze_minutes')) {
      context.handle(
          _snoozeMinutesMeta,
          snoozeMinutes.isAcceptableOrUnknown(
              data['snooze_minutes']!, _snoozeMinutesMeta));
    } else if (isInserting) {
      context.missing(_snoozeMinutesMeta);
    }
    if (data.containsKey('repeat_every_minutes')) {
      context.handle(
          _repeatEveryMinutesMeta,
          repeatEveryMinutes.isAcceptableOrUnknown(
              data['repeat_every_minutes']!, _repeatEveryMinutesMeta));
    } else if (isInserting) {
      context.missing(_repeatEveryMinutesMeta);
    }
    if (data.containsKey('max_repeats')) {
      context.handle(
          _maxRepeatsMeta,
          maxRepeats.isAcceptableOrUnknown(
              data['max_repeats']!, _maxRepeatsMeta));
    } else if (isInserting) {
      context.missing(_maxRepeatsMeta);
    }
    if (data.containsKey('times_of_day_json')) {
      context.handle(
          _timesOfDayJsonMeta,
          timesOfDayJson.isAcceptableOrUnknown(
              data['times_of_day_json']!, _timesOfDayJsonMeta));
    }
    if (data.containsKey('custom_dates_json')) {
      context.handle(
          _customDatesJsonMeta,
          customDatesJson.isAcceptableOrUnknown(
              data['custom_dates_json']!, _customDatesJsonMeta));
    }
    if (data.containsKey('weekdays_json')) {
      context.handle(
          _weekdaysJsonMeta,
          weekdaysJson.isAcceptableOrUnknown(
              data['weekdays_json']!, _weekdaysJsonMeta));
    }
    if (data.containsKey('hours')) {
      context.handle(
          _hoursMeta, hours.isAcceptableOrUnknown(data['hours']!, _hoursMeta));
    }
    if (data.containsKey('days')) {
      context.handle(
          _daysMeta, days.isAcceptableOrUnknown(data['days']!, _daysMeta));
    }
    if (data.containsKey('days_on')) {
      context.handle(_daysOnMeta,
          daysOn.isAcceptableOrUnknown(data['days_on']!, _daysOnMeta));
    }
    if (data.containsKey('days_off')) {
      context.handle(_daysOffMeta,
          daysOff.isAcceptableOrUnknown(data['days_off']!, _daysOffMeta));
    }
    if (data.containsKey('min_hours_between_doses')) {
      context.handle(
          _minHoursBetweenDosesMeta,
          minHoursBetweenDoses.isAcceptableOrUnknown(
              data['min_hours_between_doses']!, _minHoursBetweenDosesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {medicationId};
  @override
  DoseSchedulesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoseSchedulesTableData(
      medicationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}medication_id'])!,
      scheduleType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}schedule_type'])!,
      timezoneId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}timezone_id'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_date']),
      totalDoses: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_doses']),
      graceMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}grace_minutes'])!,
      snoozeMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}snooze_minutes'])!,
      repeatEveryMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}repeat_every_minutes'])!,
      maxRepeats: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}max_repeats'])!,
      timesOfDayJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}times_of_day_json']),
      customDatesJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}custom_dates_json']),
      weekdaysJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}weekdays_json']),
      hours: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}hours']),
      days: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}days']),
      daysOn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}days_on']),
      daysOff: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}days_off']),
      minHoursBetweenDoses: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}min_hours_between_doses']),
    );
  }

  @override
  $DoseSchedulesTableTable createAlias(String alias) {
    return $DoseSchedulesTableTable(attachedDatabase, alias);
  }
}

class DoseSchedulesTableData extends DataClass
    implements Insertable<DoseSchedulesTableData> {
  final String medicationId;
  final String scheduleType;
  final String timezoneId;
  final DateTime startDate;
  final DateTime? endDate;
  final int? totalDoses;
  final int graceMinutes;
  final int snoozeMinutes;
  final int repeatEveryMinutes;
  final int maxRepeats;
  final String? timesOfDayJson;
  final String? customDatesJson;
  final String? weekdaysJson;
  final int? hours;
  final int? days;
  final int? daysOn;
  final int? daysOff;
  final int? minHoursBetweenDoses;
  const DoseSchedulesTableData(
      {required this.medicationId,
      required this.scheduleType,
      required this.timezoneId,
      required this.startDate,
      this.endDate,
      this.totalDoses,
      required this.graceMinutes,
      required this.snoozeMinutes,
      required this.repeatEveryMinutes,
      required this.maxRepeats,
      this.timesOfDayJson,
      this.customDatesJson,
      this.weekdaysJson,
      this.hours,
      this.days,
      this.daysOn,
      this.daysOff,
      this.minHoursBetweenDoses});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['medication_id'] = Variable<String>(medicationId);
    map['schedule_type'] = Variable<String>(scheduleType);
    map['timezone_id'] = Variable<String>(timezoneId);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    if (!nullToAbsent || totalDoses != null) {
      map['total_doses'] = Variable<int>(totalDoses);
    }
    map['grace_minutes'] = Variable<int>(graceMinutes);
    map['snooze_minutes'] = Variable<int>(snoozeMinutes);
    map['repeat_every_minutes'] = Variable<int>(repeatEveryMinutes);
    map['max_repeats'] = Variable<int>(maxRepeats);
    if (!nullToAbsent || timesOfDayJson != null) {
      map['times_of_day_json'] = Variable<String>(timesOfDayJson);
    }
    if (!nullToAbsent || customDatesJson != null) {
      map['custom_dates_json'] = Variable<String>(customDatesJson);
    }
    if (!nullToAbsent || weekdaysJson != null) {
      map['weekdays_json'] = Variable<String>(weekdaysJson);
    }
    if (!nullToAbsent || hours != null) {
      map['hours'] = Variable<int>(hours);
    }
    if (!nullToAbsent || days != null) {
      map['days'] = Variable<int>(days);
    }
    if (!nullToAbsent || daysOn != null) {
      map['days_on'] = Variable<int>(daysOn);
    }
    if (!nullToAbsent || daysOff != null) {
      map['days_off'] = Variable<int>(daysOff);
    }
    if (!nullToAbsent || minHoursBetweenDoses != null) {
      map['min_hours_between_doses'] = Variable<int>(minHoursBetweenDoses);
    }
    return map;
  }

  DoseSchedulesTableCompanion toCompanion(bool nullToAbsent) {
    return DoseSchedulesTableCompanion(
      medicationId: Value(medicationId),
      scheduleType: Value(scheduleType),
      timezoneId: Value(timezoneId),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      totalDoses: totalDoses == null && nullToAbsent
          ? const Value.absent()
          : Value(totalDoses),
      graceMinutes: Value(graceMinutes),
      snoozeMinutes: Value(snoozeMinutes),
      repeatEveryMinutes: Value(repeatEveryMinutes),
      maxRepeats: Value(maxRepeats),
      timesOfDayJson: timesOfDayJson == null && nullToAbsent
          ? const Value.absent()
          : Value(timesOfDayJson),
      customDatesJson: customDatesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(customDatesJson),
      weekdaysJson: weekdaysJson == null && nullToAbsent
          ? const Value.absent()
          : Value(weekdaysJson),
      hours:
          hours == null && nullToAbsent ? const Value.absent() : Value(hours),
      days: days == null && nullToAbsent ? const Value.absent() : Value(days),
      daysOn:
          daysOn == null && nullToAbsent ? const Value.absent() : Value(daysOn),
      daysOff: daysOff == null && nullToAbsent
          ? const Value.absent()
          : Value(daysOff),
      minHoursBetweenDoses: minHoursBetweenDoses == null && nullToAbsent
          ? const Value.absent()
          : Value(minHoursBetweenDoses),
    );
  }

  factory DoseSchedulesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoseSchedulesTableData(
      medicationId: serializer.fromJson<String>(json['medicationId']),
      scheduleType: serializer.fromJson<String>(json['scheduleType']),
      timezoneId: serializer.fromJson<String>(json['timezoneId']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      totalDoses: serializer.fromJson<int?>(json['totalDoses']),
      graceMinutes: serializer.fromJson<int>(json['graceMinutes']),
      snoozeMinutes: serializer.fromJson<int>(json['snoozeMinutes']),
      repeatEveryMinutes: serializer.fromJson<int>(json['repeatEveryMinutes']),
      maxRepeats: serializer.fromJson<int>(json['maxRepeats']),
      timesOfDayJson: serializer.fromJson<String?>(json['timesOfDayJson']),
      customDatesJson: serializer.fromJson<String?>(json['customDatesJson']),
      weekdaysJson: serializer.fromJson<String?>(json['weekdaysJson']),
      hours: serializer.fromJson<int?>(json['hours']),
      days: serializer.fromJson<int?>(json['days']),
      daysOn: serializer.fromJson<int?>(json['daysOn']),
      daysOff: serializer.fromJson<int?>(json['daysOff']),
      minHoursBetweenDoses:
          serializer.fromJson<int?>(json['minHoursBetweenDoses']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'medicationId': serializer.toJson<String>(medicationId),
      'scheduleType': serializer.toJson<String>(scheduleType),
      'timezoneId': serializer.toJson<String>(timezoneId),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'totalDoses': serializer.toJson<int?>(totalDoses),
      'graceMinutes': serializer.toJson<int>(graceMinutes),
      'snoozeMinutes': serializer.toJson<int>(snoozeMinutes),
      'repeatEveryMinutes': serializer.toJson<int>(repeatEveryMinutes),
      'maxRepeats': serializer.toJson<int>(maxRepeats),
      'timesOfDayJson': serializer.toJson<String?>(timesOfDayJson),
      'customDatesJson': serializer.toJson<String?>(customDatesJson),
      'weekdaysJson': serializer.toJson<String?>(weekdaysJson),
      'hours': serializer.toJson<int?>(hours),
      'days': serializer.toJson<int?>(days),
      'daysOn': serializer.toJson<int?>(daysOn),
      'daysOff': serializer.toJson<int?>(daysOff),
      'minHoursBetweenDoses': serializer.toJson<int?>(minHoursBetweenDoses),
    };
  }

  DoseSchedulesTableData copyWith(
          {String? medicationId,
          String? scheduleType,
          String? timezoneId,
          DateTime? startDate,
          Value<DateTime?> endDate = const Value.absent(),
          Value<int?> totalDoses = const Value.absent(),
          int? graceMinutes,
          int? snoozeMinutes,
          int? repeatEveryMinutes,
          int? maxRepeats,
          Value<String?> timesOfDayJson = const Value.absent(),
          Value<String?> customDatesJson = const Value.absent(),
          Value<String?> weekdaysJson = const Value.absent(),
          Value<int?> hours = const Value.absent(),
          Value<int?> days = const Value.absent(),
          Value<int?> daysOn = const Value.absent(),
          Value<int?> daysOff = const Value.absent(),
          Value<int?> minHoursBetweenDoses = const Value.absent()}) =>
      DoseSchedulesTableData(
        medicationId: medicationId ?? this.medicationId,
        scheduleType: scheduleType ?? this.scheduleType,
        timezoneId: timezoneId ?? this.timezoneId,
        startDate: startDate ?? this.startDate,
        endDate: endDate.present ? endDate.value : this.endDate,
        totalDoses: totalDoses.present ? totalDoses.value : this.totalDoses,
        graceMinutes: graceMinutes ?? this.graceMinutes,
        snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
        repeatEveryMinutes: repeatEveryMinutes ?? this.repeatEveryMinutes,
        maxRepeats: maxRepeats ?? this.maxRepeats,
        timesOfDayJson:
            timesOfDayJson.present ? timesOfDayJson.value : this.timesOfDayJson,
        customDatesJson: customDatesJson.present
            ? customDatesJson.value
            : this.customDatesJson,
        weekdaysJson:
            weekdaysJson.present ? weekdaysJson.value : this.weekdaysJson,
        hours: hours.present ? hours.value : this.hours,
        days: days.present ? days.value : this.days,
        daysOn: daysOn.present ? daysOn.value : this.daysOn,
        daysOff: daysOff.present ? daysOff.value : this.daysOff,
        minHoursBetweenDoses: minHoursBetweenDoses.present
            ? minHoursBetweenDoses.value
            : this.minHoursBetweenDoses,
      );
  @override
  String toString() {
    return (StringBuffer('DoseSchedulesTableData(')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('totalDoses: $totalDoses, ')
          ..write('graceMinutes: $graceMinutes, ')
          ..write('snoozeMinutes: $snoozeMinutes, ')
          ..write('repeatEveryMinutes: $repeatEveryMinutes, ')
          ..write('maxRepeats: $maxRepeats, ')
          ..write('timesOfDayJson: $timesOfDayJson, ')
          ..write('customDatesJson: $customDatesJson, ')
          ..write('weekdaysJson: $weekdaysJson, ')
          ..write('hours: $hours, ')
          ..write('days: $days, ')
          ..write('daysOn: $daysOn, ')
          ..write('daysOff: $daysOff, ')
          ..write('minHoursBetweenDoses: $minHoursBetweenDoses')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      medicationId,
      scheduleType,
      timezoneId,
      startDate,
      endDate,
      totalDoses,
      graceMinutes,
      snoozeMinutes,
      repeatEveryMinutes,
      maxRepeats,
      timesOfDayJson,
      customDatesJson,
      weekdaysJson,
      hours,
      days,
      daysOn,
      daysOff,
      minHoursBetweenDoses);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoseSchedulesTableData &&
          other.medicationId == this.medicationId &&
          other.scheduleType == this.scheduleType &&
          other.timezoneId == this.timezoneId &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.totalDoses == this.totalDoses &&
          other.graceMinutes == this.graceMinutes &&
          other.snoozeMinutes == this.snoozeMinutes &&
          other.repeatEveryMinutes == this.repeatEveryMinutes &&
          other.maxRepeats == this.maxRepeats &&
          other.timesOfDayJson == this.timesOfDayJson &&
          other.customDatesJson == this.customDatesJson &&
          other.weekdaysJson == this.weekdaysJson &&
          other.hours == this.hours &&
          other.days == this.days &&
          other.daysOn == this.daysOn &&
          other.daysOff == this.daysOff &&
          other.minHoursBetweenDoses == this.minHoursBetweenDoses);
}

class DoseSchedulesTableCompanion
    extends UpdateCompanion<DoseSchedulesTableData> {
  final Value<String> medicationId;
  final Value<String> scheduleType;
  final Value<String> timezoneId;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<int?> totalDoses;
  final Value<int> graceMinutes;
  final Value<int> snoozeMinutes;
  final Value<int> repeatEveryMinutes;
  final Value<int> maxRepeats;
  final Value<String?> timesOfDayJson;
  final Value<String?> customDatesJson;
  final Value<String?> weekdaysJson;
  final Value<int?> hours;
  final Value<int?> days;
  final Value<int?> daysOn;
  final Value<int?> daysOff;
  final Value<int?> minHoursBetweenDoses;
  final Value<int> rowid;
  const DoseSchedulesTableCompanion({
    this.medicationId = const Value.absent(),
    this.scheduleType = const Value.absent(),
    this.timezoneId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.totalDoses = const Value.absent(),
    this.graceMinutes = const Value.absent(),
    this.snoozeMinutes = const Value.absent(),
    this.repeatEveryMinutes = const Value.absent(),
    this.maxRepeats = const Value.absent(),
    this.timesOfDayJson = const Value.absent(),
    this.customDatesJson = const Value.absent(),
    this.weekdaysJson = const Value.absent(),
    this.hours = const Value.absent(),
    this.days = const Value.absent(),
    this.daysOn = const Value.absent(),
    this.daysOff = const Value.absent(),
    this.minHoursBetweenDoses = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoseSchedulesTableCompanion.insert({
    required String medicationId,
    required String scheduleType,
    required String timezoneId,
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.totalDoses = const Value.absent(),
    required int graceMinutes,
    required int snoozeMinutes,
    required int repeatEveryMinutes,
    required int maxRepeats,
    this.timesOfDayJson = const Value.absent(),
    this.customDatesJson = const Value.absent(),
    this.weekdaysJson = const Value.absent(),
    this.hours = const Value.absent(),
    this.days = const Value.absent(),
    this.daysOn = const Value.absent(),
    this.daysOff = const Value.absent(),
    this.minHoursBetweenDoses = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : medicationId = Value(medicationId),
        scheduleType = Value(scheduleType),
        timezoneId = Value(timezoneId),
        startDate = Value(startDate),
        graceMinutes = Value(graceMinutes),
        snoozeMinutes = Value(snoozeMinutes),
        repeatEveryMinutes = Value(repeatEveryMinutes),
        maxRepeats = Value(maxRepeats);
  static Insertable<DoseSchedulesTableData> custom({
    Expression<String>? medicationId,
    Expression<String>? scheduleType,
    Expression<String>? timezoneId,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<int>? totalDoses,
    Expression<int>? graceMinutes,
    Expression<int>? snoozeMinutes,
    Expression<int>? repeatEveryMinutes,
    Expression<int>? maxRepeats,
    Expression<String>? timesOfDayJson,
    Expression<String>? customDatesJson,
    Expression<String>? weekdaysJson,
    Expression<int>? hours,
    Expression<int>? days,
    Expression<int>? daysOn,
    Expression<int>? daysOff,
    Expression<int>? minHoursBetweenDoses,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (medicationId != null) 'medication_id': medicationId,
      if (scheduleType != null) 'schedule_type': scheduleType,
      if (timezoneId != null) 'timezone_id': timezoneId,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (totalDoses != null) 'total_doses': totalDoses,
      if (graceMinutes != null) 'grace_minutes': graceMinutes,
      if (snoozeMinutes != null) 'snooze_minutes': snoozeMinutes,
      if (repeatEveryMinutes != null)
        'repeat_every_minutes': repeatEveryMinutes,
      if (maxRepeats != null) 'max_repeats': maxRepeats,
      if (timesOfDayJson != null) 'times_of_day_json': timesOfDayJson,
      if (customDatesJson != null) 'custom_dates_json': customDatesJson,
      if (weekdaysJson != null) 'weekdays_json': weekdaysJson,
      if (hours != null) 'hours': hours,
      if (days != null) 'days': days,
      if (daysOn != null) 'days_on': daysOn,
      if (daysOff != null) 'days_off': daysOff,
      if (minHoursBetweenDoses != null)
        'min_hours_between_doses': minHoursBetweenDoses,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoseSchedulesTableCompanion copyWith(
      {Value<String>? medicationId,
      Value<String>? scheduleType,
      Value<String>? timezoneId,
      Value<DateTime>? startDate,
      Value<DateTime?>? endDate,
      Value<int?>? totalDoses,
      Value<int>? graceMinutes,
      Value<int>? snoozeMinutes,
      Value<int>? repeatEveryMinutes,
      Value<int>? maxRepeats,
      Value<String?>? timesOfDayJson,
      Value<String?>? customDatesJson,
      Value<String?>? weekdaysJson,
      Value<int?>? hours,
      Value<int?>? days,
      Value<int?>? daysOn,
      Value<int?>? daysOff,
      Value<int?>? minHoursBetweenDoses,
      Value<int>? rowid}) {
    return DoseSchedulesTableCompanion(
      medicationId: medicationId ?? this.medicationId,
      scheduleType: scheduleType ?? this.scheduleType,
      timezoneId: timezoneId ?? this.timezoneId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      totalDoses: totalDoses ?? this.totalDoses,
      graceMinutes: graceMinutes ?? this.graceMinutes,
      snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
      repeatEveryMinutes: repeatEveryMinutes ?? this.repeatEveryMinutes,
      maxRepeats: maxRepeats ?? this.maxRepeats,
      timesOfDayJson: timesOfDayJson ?? this.timesOfDayJson,
      customDatesJson: customDatesJson ?? this.customDatesJson,
      weekdaysJson: weekdaysJson ?? this.weekdaysJson,
      hours: hours ?? this.hours,
      days: days ?? this.days,
      daysOn: daysOn ?? this.daysOn,
      daysOff: daysOff ?? this.daysOff,
      minHoursBetweenDoses: minHoursBetweenDoses ?? this.minHoursBetweenDoses,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (scheduleType.present) {
      map['schedule_type'] = Variable<String>(scheduleType.value);
    }
    if (timezoneId.present) {
      map['timezone_id'] = Variable<String>(timezoneId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (totalDoses.present) {
      map['total_doses'] = Variable<int>(totalDoses.value);
    }
    if (graceMinutes.present) {
      map['grace_minutes'] = Variable<int>(graceMinutes.value);
    }
    if (snoozeMinutes.present) {
      map['snooze_minutes'] = Variable<int>(snoozeMinutes.value);
    }
    if (repeatEveryMinutes.present) {
      map['repeat_every_minutes'] = Variable<int>(repeatEveryMinutes.value);
    }
    if (maxRepeats.present) {
      map['max_repeats'] = Variable<int>(maxRepeats.value);
    }
    if (timesOfDayJson.present) {
      map['times_of_day_json'] = Variable<String>(timesOfDayJson.value);
    }
    if (customDatesJson.present) {
      map['custom_dates_json'] = Variable<String>(customDatesJson.value);
    }
    if (weekdaysJson.present) {
      map['weekdays_json'] = Variable<String>(weekdaysJson.value);
    }
    if (hours.present) {
      map['hours'] = Variable<int>(hours.value);
    }
    if (days.present) {
      map['days'] = Variable<int>(days.value);
    }
    if (daysOn.present) {
      map['days_on'] = Variable<int>(daysOn.value);
    }
    if (daysOff.present) {
      map['days_off'] = Variable<int>(daysOff.value);
    }
    if (minHoursBetweenDoses.present) {
      map['min_hours_between_doses'] =
          Variable<int>(minHoursBetweenDoses.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoseSchedulesTableCompanion(')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('totalDoses: $totalDoses, ')
          ..write('graceMinutes: $graceMinutes, ')
          ..write('snoozeMinutes: $snoozeMinutes, ')
          ..write('repeatEveryMinutes: $repeatEveryMinutes, ')
          ..write('maxRepeats: $maxRepeats, ')
          ..write('timesOfDayJson: $timesOfDayJson, ')
          ..write('customDatesJson: $customDatesJson, ')
          ..write('weekdaysJson: $weekdaysJson, ')
          ..write('hours: $hours, ')
          ..write('days: $days, ')
          ..write('daysOn: $daysOn, ')
          ..write('daysOff: $daysOff, ')
          ..write('minHoursBetweenDoses: $minHoursBetweenDoses, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoseEventsTableTable extends DoseEventsTable
    with TableInfo<$DoseEventsTableTable, DoseEventsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoseEventsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _medicationIdMeta =
      const VerificationMeta('medicationId');
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
      'medication_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scheduledAtMeta =
      const VerificationMeta('scheduledAt');
  @override
  late final GeneratedColumn<DateTime> scheduledAt = GeneratedColumn<DateTime>(
      'scheduled_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _localWallClockMeta =
      const VerificationMeta('localWallClock');
  @override
  late final GeneratedColumn<String> localWallClock = GeneratedColumn<String>(
      'local_wall_clock', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _timezoneIdMeta =
      const VerificationMeta('timezoneId');
  @override
  late final GeneratedColumn<String> timezoneId = GeneratedColumn<String>(
      'timezone_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _notificationIdMeta =
      const VerificationMeta('notificationId');
  @override
  late final GeneratedColumn<int> notificationId = GeneratedColumn<int>(
      'notification_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _resolvedAtMeta =
      const VerificationMeta('resolvedAt');
  @override
  late final GeneratedColumn<DateTime> resolvedAt = GeneratedColumn<DateTime>(
      'resolved_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _resolvedByMeta =
      const VerificationMeta('resolvedBy');
  @override
  late final GeneratedColumn<String> resolvedBy = GeneratedColumn<String>(
      'resolved_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        medicationId,
        scheduledAt,
        localWallClock,
        timezoneId,
        status,
        notificationId,
        resolvedAt,
        resolvedBy
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dose_events_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<DoseEventsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
          _medicationIdMeta,
          medicationId.isAcceptableOrUnknown(
              data['medication_id']!, _medicationIdMeta));
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('scheduled_at')) {
      context.handle(
          _scheduledAtMeta,
          scheduledAt.isAcceptableOrUnknown(
              data['scheduled_at']!, _scheduledAtMeta));
    } else if (isInserting) {
      context.missing(_scheduledAtMeta);
    }
    if (data.containsKey('local_wall_clock')) {
      context.handle(
          _localWallClockMeta,
          localWallClock.isAcceptableOrUnknown(
              data['local_wall_clock']!, _localWallClockMeta));
    } else if (isInserting) {
      context.missing(_localWallClockMeta);
    }
    if (data.containsKey('timezone_id')) {
      context.handle(
          _timezoneIdMeta,
          timezoneId.isAcceptableOrUnknown(
              data['timezone_id']!, _timezoneIdMeta));
    } else if (isInserting) {
      context.missing(_timezoneIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('notification_id')) {
      context.handle(
          _notificationIdMeta,
          notificationId.isAcceptableOrUnknown(
              data['notification_id']!, _notificationIdMeta));
    }
    if (data.containsKey('resolved_at')) {
      context.handle(
          _resolvedAtMeta,
          resolvedAt.isAcceptableOrUnknown(
              data['resolved_at']!, _resolvedAtMeta));
    }
    if (data.containsKey('resolved_by')) {
      context.handle(
          _resolvedByMeta,
          resolvedBy.isAcceptableOrUnknown(
              data['resolved_by']!, _resolvedByMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DoseEventsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoseEventsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      medicationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}medication_id'])!,
      scheduledAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}scheduled_at'])!,
      localWallClock: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}local_wall_clock'])!,
      timezoneId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}timezone_id'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      notificationId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}notification_id']),
      resolvedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}resolved_at']),
      resolvedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}resolved_by']),
    );
  }

  @override
  $DoseEventsTableTable createAlias(String alias) {
    return $DoseEventsTableTable(attachedDatabase, alias);
  }
}

class DoseEventsTableData extends DataClass
    implements Insertable<DoseEventsTableData> {
  final String id;
  final String medicationId;
  final DateTime scheduledAt;
  final String localWallClock;
  final String timezoneId;
  final String status;
  final int? notificationId;
  final DateTime? resolvedAt;
  final String? resolvedBy;
  const DoseEventsTableData(
      {required this.id,
      required this.medicationId,
      required this.scheduledAt,
      required this.localWallClock,
      required this.timezoneId,
      required this.status,
      this.notificationId,
      this.resolvedAt,
      this.resolvedBy});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['medication_id'] = Variable<String>(medicationId);
    map['scheduled_at'] = Variable<DateTime>(scheduledAt);
    map['local_wall_clock'] = Variable<String>(localWallClock);
    map['timezone_id'] = Variable<String>(timezoneId);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notificationId != null) {
      map['notification_id'] = Variable<int>(notificationId);
    }
    if (!nullToAbsent || resolvedAt != null) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt);
    }
    if (!nullToAbsent || resolvedBy != null) {
      map['resolved_by'] = Variable<String>(resolvedBy);
    }
    return map;
  }

  DoseEventsTableCompanion toCompanion(bool nullToAbsent) {
    return DoseEventsTableCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      scheduledAt: Value(scheduledAt),
      localWallClock: Value(localWallClock),
      timezoneId: Value(timezoneId),
      status: Value(status),
      notificationId: notificationId == null && nullToAbsent
          ? const Value.absent()
          : Value(notificationId),
      resolvedAt: resolvedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedAt),
      resolvedBy: resolvedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedBy),
    );
  }

  factory DoseEventsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoseEventsTableData(
      id: serializer.fromJson<String>(json['id']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      scheduledAt: serializer.fromJson<DateTime>(json['scheduledAt']),
      localWallClock: serializer.fromJson<String>(json['localWallClock']),
      timezoneId: serializer.fromJson<String>(json['timezoneId']),
      status: serializer.fromJson<String>(json['status']),
      notificationId: serializer.fromJson<int?>(json['notificationId']),
      resolvedAt: serializer.fromJson<DateTime?>(json['resolvedAt']),
      resolvedBy: serializer.fromJson<String?>(json['resolvedBy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'medicationId': serializer.toJson<String>(medicationId),
      'scheduledAt': serializer.toJson<DateTime>(scheduledAt),
      'localWallClock': serializer.toJson<String>(localWallClock),
      'timezoneId': serializer.toJson<String>(timezoneId),
      'status': serializer.toJson<String>(status),
      'notificationId': serializer.toJson<int?>(notificationId),
      'resolvedAt': serializer.toJson<DateTime?>(resolvedAt),
      'resolvedBy': serializer.toJson<String?>(resolvedBy),
    };
  }

  DoseEventsTableData copyWith(
          {String? id,
          String? medicationId,
          DateTime? scheduledAt,
          String? localWallClock,
          String? timezoneId,
          String? status,
          Value<int?> notificationId = const Value.absent(),
          Value<DateTime?> resolvedAt = const Value.absent(),
          Value<String?> resolvedBy = const Value.absent()}) =>
      DoseEventsTableData(
        id: id ?? this.id,
        medicationId: medicationId ?? this.medicationId,
        scheduledAt: scheduledAt ?? this.scheduledAt,
        localWallClock: localWallClock ?? this.localWallClock,
        timezoneId: timezoneId ?? this.timezoneId,
        status: status ?? this.status,
        notificationId:
            notificationId.present ? notificationId.value : this.notificationId,
        resolvedAt: resolvedAt.present ? resolvedAt.value : this.resolvedAt,
        resolvedBy: resolvedBy.present ? resolvedBy.value : this.resolvedBy,
      );
  @override
  String toString() {
    return (StringBuffer('DoseEventsTableData(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('localWallClock: $localWallClock, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('status: $status, ')
          ..write('notificationId: $notificationId, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('resolvedBy: $resolvedBy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, medicationId, scheduledAt, localWallClock,
      timezoneId, status, notificationId, resolvedAt, resolvedBy);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoseEventsTableData &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.scheduledAt == this.scheduledAt &&
          other.localWallClock == this.localWallClock &&
          other.timezoneId == this.timezoneId &&
          other.status == this.status &&
          other.notificationId == this.notificationId &&
          other.resolvedAt == this.resolvedAt &&
          other.resolvedBy == this.resolvedBy);
}

class DoseEventsTableCompanion extends UpdateCompanion<DoseEventsTableData> {
  final Value<String> id;
  final Value<String> medicationId;
  final Value<DateTime> scheduledAt;
  final Value<String> localWallClock;
  final Value<String> timezoneId;
  final Value<String> status;
  final Value<int?> notificationId;
  final Value<DateTime?> resolvedAt;
  final Value<String?> resolvedBy;
  final Value<int> rowid;
  const DoseEventsTableCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.localWallClock = const Value.absent(),
    this.timezoneId = const Value.absent(),
    this.status = const Value.absent(),
    this.notificationId = const Value.absent(),
    this.resolvedAt = const Value.absent(),
    this.resolvedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoseEventsTableCompanion.insert({
    required String id,
    required String medicationId,
    required DateTime scheduledAt,
    required String localWallClock,
    required String timezoneId,
    required String status,
    this.notificationId = const Value.absent(),
    this.resolvedAt = const Value.absent(),
    this.resolvedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        medicationId = Value(medicationId),
        scheduledAt = Value(scheduledAt),
        localWallClock = Value(localWallClock),
        timezoneId = Value(timezoneId),
        status = Value(status);
  static Insertable<DoseEventsTableData> custom({
    Expression<String>? id,
    Expression<String>? medicationId,
    Expression<DateTime>? scheduledAt,
    Expression<String>? localWallClock,
    Expression<String>? timezoneId,
    Expression<String>? status,
    Expression<int>? notificationId,
    Expression<DateTime>? resolvedAt,
    Expression<String>? resolvedBy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (scheduledAt != null) 'scheduled_at': scheduledAt,
      if (localWallClock != null) 'local_wall_clock': localWallClock,
      if (timezoneId != null) 'timezone_id': timezoneId,
      if (status != null) 'status': status,
      if (notificationId != null) 'notification_id': notificationId,
      if (resolvedAt != null) 'resolved_at': resolvedAt,
      if (resolvedBy != null) 'resolved_by': resolvedBy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoseEventsTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? medicationId,
      Value<DateTime>? scheduledAt,
      Value<String>? localWallClock,
      Value<String>? timezoneId,
      Value<String>? status,
      Value<int?>? notificationId,
      Value<DateTime?>? resolvedAt,
      Value<String?>? resolvedBy,
      Value<int>? rowid}) {
    return DoseEventsTableCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      localWallClock: localWallClock ?? this.localWallClock,
      timezoneId: timezoneId ?? this.timezoneId,
      status: status ?? this.status,
      notificationId: notificationId ?? this.notificationId,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      resolvedBy: resolvedBy ?? this.resolvedBy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (scheduledAt.present) {
      map['scheduled_at'] = Variable<DateTime>(scheduledAt.value);
    }
    if (localWallClock.present) {
      map['local_wall_clock'] = Variable<String>(localWallClock.value);
    }
    if (timezoneId.present) {
      map['timezone_id'] = Variable<String>(timezoneId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notificationId.present) {
      map['notification_id'] = Variable<int>(notificationId.value);
    }
    if (resolvedAt.present) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt.value);
    }
    if (resolvedBy.present) {
      map['resolved_by'] = Variable<String>(resolvedBy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoseEventsTableCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('localWallClock: $localWallClock, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('status: $status, ')
          ..write('notificationId: $notificationId, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('resolvedBy: $resolvedBy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IntakeRecordsTableTable extends IntakeRecordsTable
    with TableInfo<$IntakeRecordsTableTable, IntakeRecordsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IntakeRecordsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _doseEventIdMeta =
      const VerificationMeta('doseEventId');
  @override
  late final GeneratedColumn<String> doseEventId = GeneratedColumn<String>(
      'dose_event_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _takenAtMeta =
      const VerificationMeta('takenAt');
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
      'taken_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _amountTakenMeta =
      const VerificationMeta('amountTaken');
  @override
  late final GeneratedColumn<double> amountTaken = GeneratedColumn<double>(
      'amount_taken', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, doseEventId, takenAt, amountTaken, note, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'intake_records_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<IntakeRecordsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('dose_event_id')) {
      context.handle(
          _doseEventIdMeta,
          doseEventId.isAcceptableOrUnknown(
              data['dose_event_id']!, _doseEventIdMeta));
    } else if (isInserting) {
      context.missing(_doseEventIdMeta);
    }
    if (data.containsKey('taken_at')) {
      context.handle(_takenAtMeta,
          takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta));
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('amount_taken')) {
      context.handle(
          _amountTakenMeta,
          amountTaken.isAcceptableOrUnknown(
              data['amount_taken']!, _amountTakenMeta));
    } else if (isInserting) {
      context.missing(_amountTakenMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IntakeRecordsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IntakeRecordsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      doseEventId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}dose_event_id'])!,
      takenAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}taken_at'])!,
      amountTaken: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount_taken'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
    );
  }

  @override
  $IntakeRecordsTableTable createAlias(String alias) {
    return $IntakeRecordsTableTable(attachedDatabase, alias);
  }
}

class IntakeRecordsTableData extends DataClass
    implements Insertable<IntakeRecordsTableData> {
  final String id;
  final String doseEventId;
  final DateTime takenAt;
  final double amountTaken;
  final String? note;
  final String source;
  const IntakeRecordsTableData(
      {required this.id,
      required this.doseEventId,
      required this.takenAt,
      required this.amountTaken,
      this.note,
      required this.source});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dose_event_id'] = Variable<String>(doseEventId);
    map['taken_at'] = Variable<DateTime>(takenAt);
    map['amount_taken'] = Variable<double>(amountTaken);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['source'] = Variable<String>(source);
    return map;
  }

  IntakeRecordsTableCompanion toCompanion(bool nullToAbsent) {
    return IntakeRecordsTableCompanion(
      id: Value(id),
      doseEventId: Value(doseEventId),
      takenAt: Value(takenAt),
      amountTaken: Value(amountTaken),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      source: Value(source),
    );
  }

  factory IntakeRecordsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IntakeRecordsTableData(
      id: serializer.fromJson<String>(json['id']),
      doseEventId: serializer.fromJson<String>(json['doseEventId']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      amountTaken: serializer.fromJson<double>(json['amountTaken']),
      note: serializer.fromJson<String?>(json['note']),
      source: serializer.fromJson<String>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'doseEventId': serializer.toJson<String>(doseEventId),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'amountTaken': serializer.toJson<double>(amountTaken),
      'note': serializer.toJson<String?>(note),
      'source': serializer.toJson<String>(source),
    };
  }

  IntakeRecordsTableData copyWith(
          {String? id,
          String? doseEventId,
          DateTime? takenAt,
          double? amountTaken,
          Value<String?> note = const Value.absent(),
          String? source}) =>
      IntakeRecordsTableData(
        id: id ?? this.id,
        doseEventId: doseEventId ?? this.doseEventId,
        takenAt: takenAt ?? this.takenAt,
        amountTaken: amountTaken ?? this.amountTaken,
        note: note.present ? note.value : this.note,
        source: source ?? this.source,
      );
  @override
  String toString() {
    return (StringBuffer('IntakeRecordsTableData(')
          ..write('id: $id, ')
          ..write('doseEventId: $doseEventId, ')
          ..write('takenAt: $takenAt, ')
          ..write('amountTaken: $amountTaken, ')
          ..write('note: $note, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, doseEventId, takenAt, amountTaken, note, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IntakeRecordsTableData &&
          other.id == this.id &&
          other.doseEventId == this.doseEventId &&
          other.takenAt == this.takenAt &&
          other.amountTaken == this.amountTaken &&
          other.note == this.note &&
          other.source == this.source);
}

class IntakeRecordsTableCompanion
    extends UpdateCompanion<IntakeRecordsTableData> {
  final Value<String> id;
  final Value<String> doseEventId;
  final Value<DateTime> takenAt;
  final Value<double> amountTaken;
  final Value<String?> note;
  final Value<String> source;
  final Value<int> rowid;
  const IntakeRecordsTableCompanion({
    this.id = const Value.absent(),
    this.doseEventId = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.amountTaken = const Value.absent(),
    this.note = const Value.absent(),
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IntakeRecordsTableCompanion.insert({
    required String id,
    required String doseEventId,
    required DateTime takenAt,
    required double amountTaken,
    this.note = const Value.absent(),
    required String source,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        doseEventId = Value(doseEventId),
        takenAt = Value(takenAt),
        amountTaken = Value(amountTaken),
        source = Value(source);
  static Insertable<IntakeRecordsTableData> custom({
    Expression<String>? id,
    Expression<String>? doseEventId,
    Expression<DateTime>? takenAt,
    Expression<double>? amountTaken,
    Expression<String>? note,
    Expression<String>? source,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (doseEventId != null) 'dose_event_id': doseEventId,
      if (takenAt != null) 'taken_at': takenAt,
      if (amountTaken != null) 'amount_taken': amountTaken,
      if (note != null) 'note': note,
      if (source != null) 'source': source,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IntakeRecordsTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? doseEventId,
      Value<DateTime>? takenAt,
      Value<double>? amountTaken,
      Value<String?>? note,
      Value<String>? source,
      Value<int>? rowid}) {
    return IntakeRecordsTableCompanion(
      id: id ?? this.id,
      doseEventId: doseEventId ?? this.doseEventId,
      takenAt: takenAt ?? this.takenAt,
      amountTaken: amountTaken ?? this.amountTaken,
      note: note ?? this.note,
      source: source ?? this.source,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (doseEventId.present) {
      map['dose_event_id'] = Variable<String>(doseEventId.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (amountTaken.present) {
      map['amount_taken'] = Variable<double>(amountTaken.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IntakeRecordsTableCompanion(')
          ..write('id: $id, ')
          ..write('doseEventId: $doseEventId, ')
          ..write('takenAt: $takenAt, ')
          ..write('amountTaken: $amountTaken, ')
          ..write('note: $note, ')
          ..write('source: $source, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoriesTableTable extends InventoriesTable
    with TableInfo<$InventoriesTableTable, InventoriesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoriesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _medicationIdMeta =
      const VerificationMeta('medicationId');
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
      'medication_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _currentQuantityMeta =
      const VerificationMeta('currentQuantity');
  @override
  late final GeneratedColumn<double> currentQuantity = GeneratedColumn<double>(
      'current_quantity', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
      'unit', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lowStockThresholdMeta =
      const VerificationMeta('lowStockThreshold');
  @override
  late final GeneratedColumn<double> lowStockThreshold =
      GeneratedColumn<double>('low_stock_threshold', aliasedName, false,
          type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _refillReminderTimeMeta =
      const VerificationMeta('refillReminderTime');
  @override
  late final GeneratedColumn<DateTime> refillReminderTime =
      GeneratedColumn<DateTime>('refill_reminder_time', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _expiryDateMeta =
      const VerificationMeta('expiryDate');
  @override
  late final GeneratedColumn<DateTime> expiryDate = GeneratedColumn<DateTime>(
      'expiry_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        medicationId,
        currentQuantity,
        unit,
        lowStockThreshold,
        refillReminderTime,
        expiryDate
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventories_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<InventoriesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('medication_id')) {
      context.handle(
          _medicationIdMeta,
          medicationId.isAcceptableOrUnknown(
              data['medication_id']!, _medicationIdMeta));
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('current_quantity')) {
      context.handle(
          _currentQuantityMeta,
          currentQuantity.isAcceptableOrUnknown(
              data['current_quantity']!, _currentQuantityMeta));
    } else if (isInserting) {
      context.missing(_currentQuantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
          _unitMeta, unit.isAcceptableOrUnknown(data['unit']!, _unitMeta));
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('low_stock_threshold')) {
      context.handle(
          _lowStockThresholdMeta,
          lowStockThreshold.isAcceptableOrUnknown(
              data['low_stock_threshold']!, _lowStockThresholdMeta));
    } else if (isInserting) {
      context.missing(_lowStockThresholdMeta);
    }
    if (data.containsKey('refill_reminder_time')) {
      context.handle(
          _refillReminderTimeMeta,
          refillReminderTime.isAcceptableOrUnknown(
              data['refill_reminder_time']!, _refillReminderTimeMeta));
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
          _expiryDateMeta,
          expiryDate.isAcceptableOrUnknown(
              data['expiry_date']!, _expiryDateMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {medicationId};
  @override
  InventoriesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoriesTableData(
      medicationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}medication_id'])!,
      currentQuantity: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}current_quantity'])!,
      unit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit'])!,
      lowStockThreshold: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}low_stock_threshold'])!,
      refillReminderTime: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}refill_reminder_time']),
      expiryDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}expiry_date']),
    );
  }

  @override
  $InventoriesTableTable createAlias(String alias) {
    return $InventoriesTableTable(attachedDatabase, alias);
  }
}

class InventoriesTableData extends DataClass
    implements Insertable<InventoriesTableData> {
  final String medicationId;
  final double currentQuantity;
  final String unit;
  final double lowStockThreshold;
  final DateTime? refillReminderTime;
  final DateTime? expiryDate;
  const InventoriesTableData(
      {required this.medicationId,
      required this.currentQuantity,
      required this.unit,
      required this.lowStockThreshold,
      this.refillReminderTime,
      this.expiryDate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['medication_id'] = Variable<String>(medicationId);
    map['current_quantity'] = Variable<double>(currentQuantity);
    map['unit'] = Variable<String>(unit);
    map['low_stock_threshold'] = Variable<double>(lowStockThreshold);
    if (!nullToAbsent || refillReminderTime != null) {
      map['refill_reminder_time'] = Variable<DateTime>(refillReminderTime);
    }
    if (!nullToAbsent || expiryDate != null) {
      map['expiry_date'] = Variable<DateTime>(expiryDate);
    }
    return map;
  }

  InventoriesTableCompanion toCompanion(bool nullToAbsent) {
    return InventoriesTableCompanion(
      medicationId: Value(medicationId),
      currentQuantity: Value(currentQuantity),
      unit: Value(unit),
      lowStockThreshold: Value(lowStockThreshold),
      refillReminderTime: refillReminderTime == null && nullToAbsent
          ? const Value.absent()
          : Value(refillReminderTime),
      expiryDate: expiryDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expiryDate),
    );
  }

  factory InventoriesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoriesTableData(
      medicationId: serializer.fromJson<String>(json['medicationId']),
      currentQuantity: serializer.fromJson<double>(json['currentQuantity']),
      unit: serializer.fromJson<String>(json['unit']),
      lowStockThreshold: serializer.fromJson<double>(json['lowStockThreshold']),
      refillReminderTime:
          serializer.fromJson<DateTime?>(json['refillReminderTime']),
      expiryDate: serializer.fromJson<DateTime?>(json['expiryDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'medicationId': serializer.toJson<String>(medicationId),
      'currentQuantity': serializer.toJson<double>(currentQuantity),
      'unit': serializer.toJson<String>(unit),
      'lowStockThreshold': serializer.toJson<double>(lowStockThreshold),
      'refillReminderTime': serializer.toJson<DateTime?>(refillReminderTime),
      'expiryDate': serializer.toJson<DateTime?>(expiryDate),
    };
  }

  InventoriesTableData copyWith(
          {String? medicationId,
          double? currentQuantity,
          String? unit,
          double? lowStockThreshold,
          Value<DateTime?> refillReminderTime = const Value.absent(),
          Value<DateTime?> expiryDate = const Value.absent()}) =>
      InventoriesTableData(
        medicationId: medicationId ?? this.medicationId,
        currentQuantity: currentQuantity ?? this.currentQuantity,
        unit: unit ?? this.unit,
        lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
        refillReminderTime: refillReminderTime.present
            ? refillReminderTime.value
            : this.refillReminderTime,
        expiryDate: expiryDate.present ? expiryDate.value : this.expiryDate,
      );
  @override
  String toString() {
    return (StringBuffer('InventoriesTableData(')
          ..write('medicationId: $medicationId, ')
          ..write('currentQuantity: $currentQuantity, ')
          ..write('unit: $unit, ')
          ..write('lowStockThreshold: $lowStockThreshold, ')
          ..write('refillReminderTime: $refillReminderTime, ')
          ..write('expiryDate: $expiryDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(medicationId, currentQuantity, unit,
      lowStockThreshold, refillReminderTime, expiryDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoriesTableData &&
          other.medicationId == this.medicationId &&
          other.currentQuantity == this.currentQuantity &&
          other.unit == this.unit &&
          other.lowStockThreshold == this.lowStockThreshold &&
          other.refillReminderTime == this.refillReminderTime &&
          other.expiryDate == this.expiryDate);
}

class InventoriesTableCompanion extends UpdateCompanion<InventoriesTableData> {
  final Value<String> medicationId;
  final Value<double> currentQuantity;
  final Value<String> unit;
  final Value<double> lowStockThreshold;
  final Value<DateTime?> refillReminderTime;
  final Value<DateTime?> expiryDate;
  final Value<int> rowid;
  const InventoriesTableCompanion({
    this.medicationId = const Value.absent(),
    this.currentQuantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.lowStockThreshold = const Value.absent(),
    this.refillReminderTime = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoriesTableCompanion.insert({
    required String medicationId,
    required double currentQuantity,
    required String unit,
    required double lowStockThreshold,
    this.refillReminderTime = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : medicationId = Value(medicationId),
        currentQuantity = Value(currentQuantity),
        unit = Value(unit),
        lowStockThreshold = Value(lowStockThreshold);
  static Insertable<InventoriesTableData> custom({
    Expression<String>? medicationId,
    Expression<double>? currentQuantity,
    Expression<String>? unit,
    Expression<double>? lowStockThreshold,
    Expression<DateTime>? refillReminderTime,
    Expression<DateTime>? expiryDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (medicationId != null) 'medication_id': medicationId,
      if (currentQuantity != null) 'current_quantity': currentQuantity,
      if (unit != null) 'unit': unit,
      if (lowStockThreshold != null) 'low_stock_threshold': lowStockThreshold,
      if (refillReminderTime != null)
        'refill_reminder_time': refillReminderTime,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoriesTableCompanion copyWith(
      {Value<String>? medicationId,
      Value<double>? currentQuantity,
      Value<String>? unit,
      Value<double>? lowStockThreshold,
      Value<DateTime?>? refillReminderTime,
      Value<DateTime?>? expiryDate,
      Value<int>? rowid}) {
    return InventoriesTableCompanion(
      medicationId: medicationId ?? this.medicationId,
      currentQuantity: currentQuantity ?? this.currentQuantity,
      unit: unit ?? this.unit,
      lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
      refillReminderTime: refillReminderTime ?? this.refillReminderTime,
      expiryDate: expiryDate ?? this.expiryDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (currentQuantity.present) {
      map['current_quantity'] = Variable<double>(currentQuantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (lowStockThreshold.present) {
      map['low_stock_threshold'] = Variable<double>(lowStockThreshold.value);
    }
    if (refillReminderTime.present) {
      map['refill_reminder_time'] =
          Variable<DateTime>(refillReminderTime.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<DateTime>(expiryDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoriesTableCompanion(')
          ..write('medicationId: $medicationId, ')
          ..write('currentQuantity: $currentQuantity, ')
          ..write('unit: $unit, ')
          ..write('lowStockThreshold: $lowStockThreshold, ')
          ..write('refillReminderTime: $refillReminderTime, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryLogsTableTable extends InventoryLogsTable
    with TableInfo<$InventoryLogsTableTable, InventoryLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryLogsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _medicationIdMeta =
      const VerificationMeta('medicationId');
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
      'medication_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _changedQuantityMeta =
      const VerificationMeta('changedQuantity');
  @override
  late final GeneratedColumn<double> changedQuantity = GeneratedColumn<double>(
      'changed_quantity', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, medicationId, changedQuantity, type, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_logs_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<InventoryLogsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
          _medicationIdMeta,
          medicationId.isAcceptableOrUnknown(
              data['medication_id']!, _medicationIdMeta));
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('changed_quantity')) {
      context.handle(
          _changedQuantityMeta,
          changedQuantity.isAcceptableOrUnknown(
              data['changed_quantity']!, _changedQuantityMeta));
    } else if (isInserting) {
      context.missing(_changedQuantityMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryLogsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryLogsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      medicationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}medication_id'])!,
      changedQuantity: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}changed_quantity'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $InventoryLogsTableTable createAlias(String alias) {
    return $InventoryLogsTableTable(attachedDatabase, alias);
  }
}

class InventoryLogsTableData extends DataClass
    implements Insertable<InventoryLogsTableData> {
  final String id;
  final String medicationId;
  final double changedQuantity;
  final String type;
  final DateTime createdAt;
  const InventoryLogsTableData(
      {required this.id,
      required this.medicationId,
      required this.changedQuantity,
      required this.type,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['medication_id'] = Variable<String>(medicationId);
    map['changed_quantity'] = Variable<double>(changedQuantity);
    map['type'] = Variable<String>(type);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InventoryLogsTableCompanion toCompanion(bool nullToAbsent) {
    return InventoryLogsTableCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      changedQuantity: Value(changedQuantity),
      type: Value(type),
      createdAt: Value(createdAt),
    );
  }

  factory InventoryLogsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryLogsTableData(
      id: serializer.fromJson<String>(json['id']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      changedQuantity: serializer.fromJson<double>(json['changedQuantity']),
      type: serializer.fromJson<String>(json['type']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'medicationId': serializer.toJson<String>(medicationId),
      'changedQuantity': serializer.toJson<double>(changedQuantity),
      'type': serializer.toJson<String>(type),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  InventoryLogsTableData copyWith(
          {String? id,
          String? medicationId,
          double? changedQuantity,
          String? type,
          DateTime? createdAt}) =>
      InventoryLogsTableData(
        id: id ?? this.id,
        medicationId: medicationId ?? this.medicationId,
        changedQuantity: changedQuantity ?? this.changedQuantity,
        type: type ?? this.type,
        createdAt: createdAt ?? this.createdAt,
      );
  @override
  String toString() {
    return (StringBuffer('InventoryLogsTableData(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('changedQuantity: $changedQuantity, ')
          ..write('type: $type, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, medicationId, changedQuantity, type, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryLogsTableData &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.changedQuantity == this.changedQuantity &&
          other.type == this.type &&
          other.createdAt == this.createdAt);
}

class InventoryLogsTableCompanion
    extends UpdateCompanion<InventoryLogsTableData> {
  final Value<String> id;
  final Value<String> medicationId;
  final Value<double> changedQuantity;
  final Value<String> type;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const InventoryLogsTableCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.changedQuantity = const Value.absent(),
    this.type = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryLogsTableCompanion.insert({
    required String id,
    required String medicationId,
    required double changedQuantity,
    required String type,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        medicationId = Value(medicationId),
        changedQuantity = Value(changedQuantity),
        type = Value(type),
        createdAt = Value(createdAt);
  static Insertable<InventoryLogsTableData> custom({
    Expression<String>? id,
    Expression<String>? medicationId,
    Expression<double>? changedQuantity,
    Expression<String>? type,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (changedQuantity != null) 'changed_quantity': changedQuantity,
      if (type != null) 'type': type,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryLogsTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? medicationId,
      Value<double>? changedQuantity,
      Value<String>? type,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return InventoryLogsTableCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      changedQuantity: changedQuantity ?? this.changedQuantity,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (changedQuantity.present) {
      map['changed_quantity'] = Variable<double>(changedQuantity.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryLogsTableCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('changedQuantity: $changedQuantity, ')
          ..write('type: $type, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncOutboxTableTable extends SyncOutboxTable
    with TableInfo<$SyncOutboxTableTable, SyncOutboxTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncOutboxTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityTypeMeta =
      const VerificationMeta('entityType');
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
      'entity_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityIdMeta =
      const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
      'entity_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _operationMeta =
      const VerificationMeta('operation');
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
      'operation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        entityType,
        entityId,
        operation,
        payloadJson,
        createdAt,
        attempts,
        lastError
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_outbox_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<SyncOutboxTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
          _entityTypeMeta,
          entityType.isAcceptableOrUnknown(
              data['entity_type']!, _entityTypeMeta));
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta,
          entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(_operationMeta,
          operation.isAcceptableOrUnknown(data['operation']!, _operationMeta));
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncOutboxTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOutboxTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      entityType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_type'])!,
      entityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      operation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
    );
  }

  @override
  $SyncOutboxTableTable createAlias(String alias) {
    return $SyncOutboxTableTable(attachedDatabase, alias);
  }
}

class SyncOutboxTableData extends DataClass
    implements Insertable<SyncOutboxTableData> {
  final String id;
  final String entityType;
  final String entityId;
  final String operation;
  final String payloadJson;
  final DateTime createdAt;
  final int attempts;
  final String? lastError;
  const SyncOutboxTableData(
      {required this.id,
      required this.entityType,
      required this.entityId,
      required this.operation,
      required this.payloadJson,
      required this.createdAt,
      required this.attempts,
      this.lastError});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  SyncOutboxTableCompanion toCompanion(bool nullToAbsent) {
    return SyncOutboxTableCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityId: Value(entityId),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      createdAt: Value(createdAt),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory SyncOutboxTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOutboxTableData(
      id: serializer.fromJson<String>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  SyncOutboxTableData copyWith(
          {String? id,
          String? entityType,
          String? entityId,
          String? operation,
          String? payloadJson,
          DateTime? createdAt,
          int? attempts,
          Value<String?> lastError = const Value.absent()}) =>
      SyncOutboxTableData(
        id: id ?? this.id,
        entityType: entityType ?? this.entityType,
        entityId: entityId ?? this.entityId,
        operation: operation ?? this.operation,
        payloadJson: payloadJson ?? this.payloadJson,
        createdAt: createdAt ?? this.createdAt,
        attempts: attempts ?? this.attempts,
        lastError: lastError.present ? lastError.value : this.lastError,
      );
  @override
  String toString() {
    return (StringBuffer('SyncOutboxTableData(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, entityType, entityId, operation,
      payloadJson, createdAt, attempts, lastError);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOutboxTableData &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.createdAt == this.createdAt &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError);
}

class SyncOutboxTableCompanion extends UpdateCompanion<SyncOutboxTableData> {
  final Value<String> id;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<DateTime> createdAt;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<int> rowid;
  const SyncOutboxTableCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncOutboxTableCompanion.insert({
    required String id,
    required String entityType,
    required String entityId,
    required String operation,
    required String payloadJson,
    required DateTime createdAt,
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        entityType = Value(entityType),
        entityId = Value(entityId),
        operation = Value(operation),
        payloadJson = Value(payloadJson),
        createdAt = Value(createdAt);
  static Insertable<SyncOutboxTableData> custom({
    Expression<String>? id,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<DateTime>? createdAt,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (createdAt != null) 'created_at': createdAt,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncOutboxTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? entityType,
      Value<String>? entityId,
      Value<String>? operation,
      Value<String>? payloadJson,
      Value<DateTime>? createdAt,
      Value<int>? attempts,
      Value<String?>? lastError,
      Value<int>? rowid}) {
    return SyncOutboxTableCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      createdAt: createdAt ?? this.createdAt,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxTableCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  late final $MedicationsTableTable medicationsTable =
      $MedicationsTableTable(this);
  late final $DoseSchedulesTableTable doseSchedulesTable =
      $DoseSchedulesTableTable(this);
  late final $DoseEventsTableTable doseEventsTable =
      $DoseEventsTableTable(this);
  late final $IntakeRecordsTableTable intakeRecordsTable =
      $IntakeRecordsTableTable(this);
  late final $InventoriesTableTable inventoriesTable =
      $InventoriesTableTable(this);
  late final $InventoryLogsTableTable inventoryLogsTable =
      $InventoryLogsTableTable(this);
  late final $SyncOutboxTableTable syncOutboxTable =
      $SyncOutboxTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        medicationsTable,
        doseSchedulesTable,
        doseEventsTable,
        intakeRecordsTable,
        inventoriesTable,
        inventoryLogsTable,
        syncOutboxTable
      ];
}
