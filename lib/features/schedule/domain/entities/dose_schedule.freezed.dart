// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dose_schedule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DoseSchedule _$DoseScheduleFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'dailyTimes':
      return DailyTimes.fromJson(json);
    case 'specificWeekdays':
      return SpecificWeekdays.fromJson(json);
    case 'everyXHours':
      return EveryXHours.fromJson(json);
    case 'everyXDays':
      return EveryXDays.fromJson(json);
    case 'cyclePattern':
      return CyclePattern.fromJson(json);
    case 'asNeeded':
      return AsNeeded.fromJson(json);
    case 'selectedDates':
      return SelectedDates.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'DoseSchedule',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$DoseSchedule {
  String get timezoneId => throw _privateConstructorUsedError;
  DateTime get startDate => throw _privateConstructorUsedError;
  int get graceMinutes => throw _privateConstructorUsedError;
  int get snoozeMinutes => throw _privateConstructorUsedError;
  int get repeatEveryMinutes => throw _privateConstructorUsedError;
  int get maxRepeats => throw _privateConstructorUsedError;
  DateTime? get endDate => throw _privateConstructorUsedError;
  int? get totalDoses => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        dailyTimes,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        specificWeekdays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXHours,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXDays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        cyclePattern,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        asNeeded,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)
        selectedDates,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DailyTimes value) dailyTimes,
    required TResult Function(SpecificWeekdays value) specificWeekdays,
    required TResult Function(EveryXHours value) everyXHours,
    required TResult Function(EveryXDays value) everyXDays,
    required TResult Function(CyclePattern value) cyclePattern,
    required TResult Function(AsNeeded value) asNeeded,
    required TResult Function(SelectedDates value) selectedDates,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DailyTimes value)? dailyTimes,
    TResult? Function(SpecificWeekdays value)? specificWeekdays,
    TResult? Function(EveryXHours value)? everyXHours,
    TResult? Function(EveryXDays value)? everyXDays,
    TResult? Function(CyclePattern value)? cyclePattern,
    TResult? Function(AsNeeded value)? asNeeded,
    TResult? Function(SelectedDates value)? selectedDates,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DailyTimes value)? dailyTimes,
    TResult Function(SpecificWeekdays value)? specificWeekdays,
    TResult Function(EveryXHours value)? everyXHours,
    TResult Function(EveryXDays value)? everyXDays,
    TResult Function(CyclePattern value)? cyclePattern,
    TResult Function(AsNeeded value)? asNeeded,
    TResult Function(SelectedDates value)? selectedDates,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DoseScheduleCopyWith<DoseSchedule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DoseScheduleCopyWith<$Res> {
  factory $DoseScheduleCopyWith(
          DoseSchedule value, $Res Function(DoseSchedule) then) =
      _$DoseScheduleCopyWithImpl<$Res, DoseSchedule>;
  @useResult
  $Res call(
      {String timezoneId,
      DateTime startDate,
      int graceMinutes,
      int snoozeMinutes,
      int repeatEveryMinutes,
      int maxRepeats,
      DateTime? endDate,
      int? totalDoses});
}

/// @nodoc
class _$DoseScheduleCopyWithImpl<$Res, $Val extends DoseSchedule>
    implements $DoseScheduleCopyWith<$Res> {
  _$DoseScheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezoneId = null,
    Object? startDate = null,
    Object? graceMinutes = null,
    Object? snoozeMinutes = null,
    Object? repeatEveryMinutes = null,
    Object? maxRepeats = null,
    Object? endDate = freezed,
    Object? totalDoses = freezed,
  }) {
    return _then(_value.copyWith(
      timezoneId: null == timezoneId
          ? _value.timezoneId
          : timezoneId // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      graceMinutes: null == graceMinutes
          ? _value.graceMinutes
          : graceMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      snoozeMinutes: null == snoozeMinutes
          ? _value.snoozeMinutes
          : snoozeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      repeatEveryMinutes: null == repeatEveryMinutes
          ? _value.repeatEveryMinutes
          : repeatEveryMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      maxRepeats: null == maxRepeats
          ? _value.maxRepeats
          : maxRepeats // ignore: cast_nullable_to_non_nullable
              as int,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalDoses: freezed == totalDoses
          ? _value.totalDoses
          : totalDoses // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DailyTimesImplCopyWith<$Res>
    implements $DoseScheduleCopyWith<$Res> {
  factory _$$DailyTimesImplCopyWith(
          _$DailyTimesImpl value, $Res Function(_$DailyTimesImpl) then) =
      __$$DailyTimesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String timezoneId,
      DateTime startDate,
      int graceMinutes,
      int snoozeMinutes,
      int repeatEveryMinutes,
      int maxRepeats,
      List<String> timesOfDay,
      List<DateTime> additionalOccurrences,
      DateTime? endDate,
      int? totalDoses});
}

/// @nodoc
class __$$DailyTimesImplCopyWithImpl<$Res>
    extends _$DoseScheduleCopyWithImpl<$Res, _$DailyTimesImpl>
    implements _$$DailyTimesImplCopyWith<$Res> {
  __$$DailyTimesImplCopyWithImpl(
      _$DailyTimesImpl _value, $Res Function(_$DailyTimesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezoneId = null,
    Object? startDate = null,
    Object? graceMinutes = null,
    Object? snoozeMinutes = null,
    Object? repeatEveryMinutes = null,
    Object? maxRepeats = null,
    Object? timesOfDay = null,
    Object? additionalOccurrences = null,
    Object? endDate = freezed,
    Object? totalDoses = freezed,
  }) {
    return _then(_$DailyTimesImpl(
      timezoneId: null == timezoneId
          ? _value.timezoneId
          : timezoneId // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      graceMinutes: null == graceMinutes
          ? _value.graceMinutes
          : graceMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      snoozeMinutes: null == snoozeMinutes
          ? _value.snoozeMinutes
          : snoozeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      repeatEveryMinutes: null == repeatEveryMinutes
          ? _value.repeatEveryMinutes
          : repeatEveryMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      maxRepeats: null == maxRepeats
          ? _value.maxRepeats
          : maxRepeats // ignore: cast_nullable_to_non_nullable
              as int,
      timesOfDay: null == timesOfDay
          ? _value._timesOfDay
          : timesOfDay // ignore: cast_nullable_to_non_nullable
              as List<String>,
      additionalOccurrences: null == additionalOccurrences
          ? _value._additionalOccurrences
          : additionalOccurrences // ignore: cast_nullable_to_non_nullable
              as List<DateTime>,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalDoses: freezed == totalDoses
          ? _value.totalDoses
          : totalDoses // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DailyTimesImpl implements DailyTimes {
  const _$DailyTimesImpl(
      {required this.timezoneId,
      required this.startDate,
      required this.graceMinutes,
      required this.snoozeMinutes,
      required this.repeatEveryMinutes,
      required this.maxRepeats,
      required final List<String> timesOfDay,
      final List<DateTime> additionalOccurrences = const [],
      this.endDate,
      this.totalDoses,
      final String? $type})
      : _timesOfDay = timesOfDay,
        _additionalOccurrences = additionalOccurrences,
        $type = $type ?? 'dailyTimes';

  factory _$DailyTimesImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailyTimesImplFromJson(json);

  @override
  final String timezoneId;
  @override
  final DateTime startDate;
  @override
  final int graceMinutes;
  @override
  final int snoozeMinutes;
  @override
  final int repeatEveryMinutes;
  @override
  final int maxRepeats;
  final List<String> _timesOfDay;
  @override
  List<String> get timesOfDay {
    if (_timesOfDay is EqualUnmodifiableListView) return _timesOfDay;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_timesOfDay);
  }

  final List<DateTime> _additionalOccurrences;
  @override
  @JsonKey()
  List<DateTime> get additionalOccurrences {
    if (_additionalOccurrences is EqualUnmodifiableListView)
      return _additionalOccurrences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_additionalOccurrences);
  }

  @override
  final DateTime? endDate;
  @override
  final int? totalDoses;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'DoseSchedule.dailyTimes(timezoneId: $timezoneId, startDate: $startDate, graceMinutes: $graceMinutes, snoozeMinutes: $snoozeMinutes, repeatEveryMinutes: $repeatEveryMinutes, maxRepeats: $maxRepeats, timesOfDay: $timesOfDay, additionalOccurrences: $additionalOccurrences, endDate: $endDate, totalDoses: $totalDoses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyTimesImpl &&
            (identical(other.timezoneId, timezoneId) ||
                other.timezoneId == timezoneId) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.graceMinutes, graceMinutes) ||
                other.graceMinutes == graceMinutes) &&
            (identical(other.snoozeMinutes, snoozeMinutes) ||
                other.snoozeMinutes == snoozeMinutes) &&
            (identical(other.repeatEveryMinutes, repeatEveryMinutes) ||
                other.repeatEveryMinutes == repeatEveryMinutes) &&
            (identical(other.maxRepeats, maxRepeats) ||
                other.maxRepeats == maxRepeats) &&
            const DeepCollectionEquality()
                .equals(other._timesOfDay, _timesOfDay) &&
            const DeepCollectionEquality()
                .equals(other._additionalOccurrences, _additionalOccurrences) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalDoses, totalDoses) ||
                other.totalDoses == totalDoses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      timezoneId,
      startDate,
      graceMinutes,
      snoozeMinutes,
      repeatEveryMinutes,
      maxRepeats,
      const DeepCollectionEquality().hash(_timesOfDay),
      const DeepCollectionEquality().hash(_additionalOccurrences),
      endDate,
      totalDoses);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyTimesImplCopyWith<_$DailyTimesImpl> get copyWith =>
      __$$DailyTimesImplCopyWithImpl<_$DailyTimesImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        dailyTimes,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        specificWeekdays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXHours,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXDays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        cyclePattern,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        asNeeded,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)
        selectedDates,
  }) {
    return dailyTimes(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        timesOfDay,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
  }) {
    return dailyTimes?.call(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        timesOfDay,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
    required TResult orElse(),
  }) {
    if (dailyTimes != null) {
      return dailyTimes(
          timezoneId,
          startDate,
          graceMinutes,
          snoozeMinutes,
          repeatEveryMinutes,
          maxRepeats,
          timesOfDay,
          additionalOccurrences,
          endDate,
          totalDoses);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DailyTimes value) dailyTimes,
    required TResult Function(SpecificWeekdays value) specificWeekdays,
    required TResult Function(EveryXHours value) everyXHours,
    required TResult Function(EveryXDays value) everyXDays,
    required TResult Function(CyclePattern value) cyclePattern,
    required TResult Function(AsNeeded value) asNeeded,
    required TResult Function(SelectedDates value) selectedDates,
  }) {
    return dailyTimes(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DailyTimes value)? dailyTimes,
    TResult? Function(SpecificWeekdays value)? specificWeekdays,
    TResult? Function(EveryXHours value)? everyXHours,
    TResult? Function(EveryXDays value)? everyXDays,
    TResult? Function(CyclePattern value)? cyclePattern,
    TResult? Function(AsNeeded value)? asNeeded,
    TResult? Function(SelectedDates value)? selectedDates,
  }) {
    return dailyTimes?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DailyTimes value)? dailyTimes,
    TResult Function(SpecificWeekdays value)? specificWeekdays,
    TResult Function(EveryXHours value)? everyXHours,
    TResult Function(EveryXDays value)? everyXDays,
    TResult Function(CyclePattern value)? cyclePattern,
    TResult Function(AsNeeded value)? asNeeded,
    TResult Function(SelectedDates value)? selectedDates,
    required TResult orElse(),
  }) {
    if (dailyTimes != null) {
      return dailyTimes(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DailyTimesImplToJson(
      this,
    );
  }
}

abstract class DailyTimes implements DoseSchedule {
  const factory DailyTimes(
      {required final String timezoneId,
      required final DateTime startDate,
      required final int graceMinutes,
      required final int snoozeMinutes,
      required final int repeatEveryMinutes,
      required final int maxRepeats,
      required final List<String> timesOfDay,
      final List<DateTime> additionalOccurrences,
      final DateTime? endDate,
      final int? totalDoses}) = _$DailyTimesImpl;

  factory DailyTimes.fromJson(Map<String, dynamic> json) =
      _$DailyTimesImpl.fromJson;

  @override
  String get timezoneId;
  @override
  DateTime get startDate;
  @override
  int get graceMinutes;
  @override
  int get snoozeMinutes;
  @override
  int get repeatEveryMinutes;
  @override
  int get maxRepeats;
  List<String> get timesOfDay;
  List<DateTime> get additionalOccurrences;
  @override
  DateTime? get endDate;
  @override
  int? get totalDoses;
  @override
  @JsonKey(ignore: true)
  _$$DailyTimesImplCopyWith<_$DailyTimesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SpecificWeekdaysImplCopyWith<$Res>
    implements $DoseScheduleCopyWith<$Res> {
  factory _$$SpecificWeekdaysImplCopyWith(_$SpecificWeekdaysImpl value,
          $Res Function(_$SpecificWeekdaysImpl) then) =
      __$$SpecificWeekdaysImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String timezoneId,
      DateTime startDate,
      int graceMinutes,
      int snoozeMinutes,
      int repeatEveryMinutes,
      int maxRepeats,
      List<int> weekdays,
      List<String> timesOfDay,
      List<DateTime> additionalOccurrences,
      DateTime? endDate,
      int? totalDoses});
}

/// @nodoc
class __$$SpecificWeekdaysImplCopyWithImpl<$Res>
    extends _$DoseScheduleCopyWithImpl<$Res, _$SpecificWeekdaysImpl>
    implements _$$SpecificWeekdaysImplCopyWith<$Res> {
  __$$SpecificWeekdaysImplCopyWithImpl(_$SpecificWeekdaysImpl _value,
      $Res Function(_$SpecificWeekdaysImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezoneId = null,
    Object? startDate = null,
    Object? graceMinutes = null,
    Object? snoozeMinutes = null,
    Object? repeatEveryMinutes = null,
    Object? maxRepeats = null,
    Object? weekdays = null,
    Object? timesOfDay = null,
    Object? additionalOccurrences = null,
    Object? endDate = freezed,
    Object? totalDoses = freezed,
  }) {
    return _then(_$SpecificWeekdaysImpl(
      timezoneId: null == timezoneId
          ? _value.timezoneId
          : timezoneId // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      graceMinutes: null == graceMinutes
          ? _value.graceMinutes
          : graceMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      snoozeMinutes: null == snoozeMinutes
          ? _value.snoozeMinutes
          : snoozeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      repeatEveryMinutes: null == repeatEveryMinutes
          ? _value.repeatEveryMinutes
          : repeatEveryMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      maxRepeats: null == maxRepeats
          ? _value.maxRepeats
          : maxRepeats // ignore: cast_nullable_to_non_nullable
              as int,
      weekdays: null == weekdays
          ? _value._weekdays
          : weekdays // ignore: cast_nullable_to_non_nullable
              as List<int>,
      timesOfDay: null == timesOfDay
          ? _value._timesOfDay
          : timesOfDay // ignore: cast_nullable_to_non_nullable
              as List<String>,
      additionalOccurrences: null == additionalOccurrences
          ? _value._additionalOccurrences
          : additionalOccurrences // ignore: cast_nullable_to_non_nullable
              as List<DateTime>,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalDoses: freezed == totalDoses
          ? _value.totalDoses
          : totalDoses // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SpecificWeekdaysImpl implements SpecificWeekdays {
  const _$SpecificWeekdaysImpl(
      {required this.timezoneId,
      required this.startDate,
      required this.graceMinutes,
      required this.snoozeMinutes,
      required this.repeatEveryMinutes,
      required this.maxRepeats,
      required final List<int> weekdays,
      required final List<String> timesOfDay,
      final List<DateTime> additionalOccurrences = const [],
      this.endDate,
      this.totalDoses,
      final String? $type})
      : _weekdays = weekdays,
        _timesOfDay = timesOfDay,
        _additionalOccurrences = additionalOccurrences,
        $type = $type ?? 'specificWeekdays';

  factory _$SpecificWeekdaysImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpecificWeekdaysImplFromJson(json);

  @override
  final String timezoneId;
  @override
  final DateTime startDate;
  @override
  final int graceMinutes;
  @override
  final int snoozeMinutes;
  @override
  final int repeatEveryMinutes;
  @override
  final int maxRepeats;
  final List<int> _weekdays;
  @override
  List<int> get weekdays {
    if (_weekdays is EqualUnmodifiableListView) return _weekdays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weekdays);
  }

  final List<String> _timesOfDay;
  @override
  List<String> get timesOfDay {
    if (_timesOfDay is EqualUnmodifiableListView) return _timesOfDay;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_timesOfDay);
  }

  final List<DateTime> _additionalOccurrences;
  @override
  @JsonKey()
  List<DateTime> get additionalOccurrences {
    if (_additionalOccurrences is EqualUnmodifiableListView)
      return _additionalOccurrences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_additionalOccurrences);
  }

  @override
  final DateTime? endDate;
  @override
  final int? totalDoses;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'DoseSchedule.specificWeekdays(timezoneId: $timezoneId, startDate: $startDate, graceMinutes: $graceMinutes, snoozeMinutes: $snoozeMinutes, repeatEveryMinutes: $repeatEveryMinutes, maxRepeats: $maxRepeats, weekdays: $weekdays, timesOfDay: $timesOfDay, additionalOccurrences: $additionalOccurrences, endDate: $endDate, totalDoses: $totalDoses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpecificWeekdaysImpl &&
            (identical(other.timezoneId, timezoneId) ||
                other.timezoneId == timezoneId) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.graceMinutes, graceMinutes) ||
                other.graceMinutes == graceMinutes) &&
            (identical(other.snoozeMinutes, snoozeMinutes) ||
                other.snoozeMinutes == snoozeMinutes) &&
            (identical(other.repeatEveryMinutes, repeatEveryMinutes) ||
                other.repeatEveryMinutes == repeatEveryMinutes) &&
            (identical(other.maxRepeats, maxRepeats) ||
                other.maxRepeats == maxRepeats) &&
            const DeepCollectionEquality().equals(other._weekdays, _weekdays) &&
            const DeepCollectionEquality()
                .equals(other._timesOfDay, _timesOfDay) &&
            const DeepCollectionEquality()
                .equals(other._additionalOccurrences, _additionalOccurrences) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalDoses, totalDoses) ||
                other.totalDoses == totalDoses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      timezoneId,
      startDate,
      graceMinutes,
      snoozeMinutes,
      repeatEveryMinutes,
      maxRepeats,
      const DeepCollectionEquality().hash(_weekdays),
      const DeepCollectionEquality().hash(_timesOfDay),
      const DeepCollectionEquality().hash(_additionalOccurrences),
      endDate,
      totalDoses);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SpecificWeekdaysImplCopyWith<_$SpecificWeekdaysImpl> get copyWith =>
      __$$SpecificWeekdaysImplCopyWithImpl<_$SpecificWeekdaysImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        dailyTimes,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        specificWeekdays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXHours,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXDays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        cyclePattern,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        asNeeded,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)
        selectedDates,
  }) {
    return specificWeekdays(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        weekdays,
        timesOfDay,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
  }) {
    return specificWeekdays?.call(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        weekdays,
        timesOfDay,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
    required TResult orElse(),
  }) {
    if (specificWeekdays != null) {
      return specificWeekdays(
          timezoneId,
          startDate,
          graceMinutes,
          snoozeMinutes,
          repeatEveryMinutes,
          maxRepeats,
          weekdays,
          timesOfDay,
          additionalOccurrences,
          endDate,
          totalDoses);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DailyTimes value) dailyTimes,
    required TResult Function(SpecificWeekdays value) specificWeekdays,
    required TResult Function(EveryXHours value) everyXHours,
    required TResult Function(EveryXDays value) everyXDays,
    required TResult Function(CyclePattern value) cyclePattern,
    required TResult Function(AsNeeded value) asNeeded,
    required TResult Function(SelectedDates value) selectedDates,
  }) {
    return specificWeekdays(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DailyTimes value)? dailyTimes,
    TResult? Function(SpecificWeekdays value)? specificWeekdays,
    TResult? Function(EveryXHours value)? everyXHours,
    TResult? Function(EveryXDays value)? everyXDays,
    TResult? Function(CyclePattern value)? cyclePattern,
    TResult? Function(AsNeeded value)? asNeeded,
    TResult? Function(SelectedDates value)? selectedDates,
  }) {
    return specificWeekdays?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DailyTimes value)? dailyTimes,
    TResult Function(SpecificWeekdays value)? specificWeekdays,
    TResult Function(EveryXHours value)? everyXHours,
    TResult Function(EveryXDays value)? everyXDays,
    TResult Function(CyclePattern value)? cyclePattern,
    TResult Function(AsNeeded value)? asNeeded,
    TResult Function(SelectedDates value)? selectedDates,
    required TResult orElse(),
  }) {
    if (specificWeekdays != null) {
      return specificWeekdays(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$SpecificWeekdaysImplToJson(
      this,
    );
  }
}

abstract class SpecificWeekdays implements DoseSchedule {
  const factory SpecificWeekdays(
      {required final String timezoneId,
      required final DateTime startDate,
      required final int graceMinutes,
      required final int snoozeMinutes,
      required final int repeatEveryMinutes,
      required final int maxRepeats,
      required final List<int> weekdays,
      required final List<String> timesOfDay,
      final List<DateTime> additionalOccurrences,
      final DateTime? endDate,
      final int? totalDoses}) = _$SpecificWeekdaysImpl;

  factory SpecificWeekdays.fromJson(Map<String, dynamic> json) =
      _$SpecificWeekdaysImpl.fromJson;

  @override
  String get timezoneId;
  @override
  DateTime get startDate;
  @override
  int get graceMinutes;
  @override
  int get snoozeMinutes;
  @override
  int get repeatEveryMinutes;
  @override
  int get maxRepeats;
  List<int> get weekdays;
  List<String> get timesOfDay;
  List<DateTime> get additionalOccurrences;
  @override
  DateTime? get endDate;
  @override
  int? get totalDoses;
  @override
  @JsonKey(ignore: true)
  _$$SpecificWeekdaysImplCopyWith<_$SpecificWeekdaysImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$EveryXHoursImplCopyWith<$Res>
    implements $DoseScheduleCopyWith<$Res> {
  factory _$$EveryXHoursImplCopyWith(
          _$EveryXHoursImpl value, $Res Function(_$EveryXHoursImpl) then) =
      __$$EveryXHoursImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String timezoneId,
      DateTime startDate,
      int graceMinutes,
      int snoozeMinutes,
      int repeatEveryMinutes,
      int maxRepeats,
      int hours,
      List<DateTime> additionalOccurrences,
      DateTime? endDate,
      int? totalDoses});
}

/// @nodoc
class __$$EveryXHoursImplCopyWithImpl<$Res>
    extends _$DoseScheduleCopyWithImpl<$Res, _$EveryXHoursImpl>
    implements _$$EveryXHoursImplCopyWith<$Res> {
  __$$EveryXHoursImplCopyWithImpl(
      _$EveryXHoursImpl _value, $Res Function(_$EveryXHoursImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezoneId = null,
    Object? startDate = null,
    Object? graceMinutes = null,
    Object? snoozeMinutes = null,
    Object? repeatEveryMinutes = null,
    Object? maxRepeats = null,
    Object? hours = null,
    Object? additionalOccurrences = null,
    Object? endDate = freezed,
    Object? totalDoses = freezed,
  }) {
    return _then(_$EveryXHoursImpl(
      timezoneId: null == timezoneId
          ? _value.timezoneId
          : timezoneId // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      graceMinutes: null == graceMinutes
          ? _value.graceMinutes
          : graceMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      snoozeMinutes: null == snoozeMinutes
          ? _value.snoozeMinutes
          : snoozeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      repeatEveryMinutes: null == repeatEveryMinutes
          ? _value.repeatEveryMinutes
          : repeatEveryMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      maxRepeats: null == maxRepeats
          ? _value.maxRepeats
          : maxRepeats // ignore: cast_nullable_to_non_nullable
              as int,
      hours: null == hours
          ? _value.hours
          : hours // ignore: cast_nullable_to_non_nullable
              as int,
      additionalOccurrences: null == additionalOccurrences
          ? _value._additionalOccurrences
          : additionalOccurrences // ignore: cast_nullable_to_non_nullable
              as List<DateTime>,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalDoses: freezed == totalDoses
          ? _value.totalDoses
          : totalDoses // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EveryXHoursImpl implements EveryXHours {
  const _$EveryXHoursImpl(
      {required this.timezoneId,
      required this.startDate,
      required this.graceMinutes,
      required this.snoozeMinutes,
      required this.repeatEveryMinutes,
      required this.maxRepeats,
      required this.hours,
      final List<DateTime> additionalOccurrences = const [],
      this.endDate,
      this.totalDoses,
      final String? $type})
      : _additionalOccurrences = additionalOccurrences,
        $type = $type ?? 'everyXHours';

  factory _$EveryXHoursImpl.fromJson(Map<String, dynamic> json) =>
      _$$EveryXHoursImplFromJson(json);

  @override
  final String timezoneId;
  @override
  final DateTime startDate;
  @override
  final int graceMinutes;
  @override
  final int snoozeMinutes;
  @override
  final int repeatEveryMinutes;
  @override
  final int maxRepeats;
  @override
  final int hours;
  final List<DateTime> _additionalOccurrences;
  @override
  @JsonKey()
  List<DateTime> get additionalOccurrences {
    if (_additionalOccurrences is EqualUnmodifiableListView)
      return _additionalOccurrences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_additionalOccurrences);
  }

  @override
  final DateTime? endDate;
  @override
  final int? totalDoses;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'DoseSchedule.everyXHours(timezoneId: $timezoneId, startDate: $startDate, graceMinutes: $graceMinutes, snoozeMinutes: $snoozeMinutes, repeatEveryMinutes: $repeatEveryMinutes, maxRepeats: $maxRepeats, hours: $hours, additionalOccurrences: $additionalOccurrences, endDate: $endDate, totalDoses: $totalDoses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EveryXHoursImpl &&
            (identical(other.timezoneId, timezoneId) ||
                other.timezoneId == timezoneId) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.graceMinutes, graceMinutes) ||
                other.graceMinutes == graceMinutes) &&
            (identical(other.snoozeMinutes, snoozeMinutes) ||
                other.snoozeMinutes == snoozeMinutes) &&
            (identical(other.repeatEveryMinutes, repeatEveryMinutes) ||
                other.repeatEveryMinutes == repeatEveryMinutes) &&
            (identical(other.maxRepeats, maxRepeats) ||
                other.maxRepeats == maxRepeats) &&
            (identical(other.hours, hours) || other.hours == hours) &&
            const DeepCollectionEquality()
                .equals(other._additionalOccurrences, _additionalOccurrences) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalDoses, totalDoses) ||
                other.totalDoses == totalDoses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      timezoneId,
      startDate,
      graceMinutes,
      snoozeMinutes,
      repeatEveryMinutes,
      maxRepeats,
      hours,
      const DeepCollectionEquality().hash(_additionalOccurrences),
      endDate,
      totalDoses);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EveryXHoursImplCopyWith<_$EveryXHoursImpl> get copyWith =>
      __$$EveryXHoursImplCopyWithImpl<_$EveryXHoursImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        dailyTimes,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        specificWeekdays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXHours,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXDays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        cyclePattern,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        asNeeded,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)
        selectedDates,
  }) {
    return everyXHours(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        hours,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
  }) {
    return everyXHours?.call(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        hours,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
    required TResult orElse(),
  }) {
    if (everyXHours != null) {
      return everyXHours(
          timezoneId,
          startDate,
          graceMinutes,
          snoozeMinutes,
          repeatEveryMinutes,
          maxRepeats,
          hours,
          additionalOccurrences,
          endDate,
          totalDoses);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DailyTimes value) dailyTimes,
    required TResult Function(SpecificWeekdays value) specificWeekdays,
    required TResult Function(EveryXHours value) everyXHours,
    required TResult Function(EveryXDays value) everyXDays,
    required TResult Function(CyclePattern value) cyclePattern,
    required TResult Function(AsNeeded value) asNeeded,
    required TResult Function(SelectedDates value) selectedDates,
  }) {
    return everyXHours(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DailyTimes value)? dailyTimes,
    TResult? Function(SpecificWeekdays value)? specificWeekdays,
    TResult? Function(EveryXHours value)? everyXHours,
    TResult? Function(EveryXDays value)? everyXDays,
    TResult? Function(CyclePattern value)? cyclePattern,
    TResult? Function(AsNeeded value)? asNeeded,
    TResult? Function(SelectedDates value)? selectedDates,
  }) {
    return everyXHours?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DailyTimes value)? dailyTimes,
    TResult Function(SpecificWeekdays value)? specificWeekdays,
    TResult Function(EveryXHours value)? everyXHours,
    TResult Function(EveryXDays value)? everyXDays,
    TResult Function(CyclePattern value)? cyclePattern,
    TResult Function(AsNeeded value)? asNeeded,
    TResult Function(SelectedDates value)? selectedDates,
    required TResult orElse(),
  }) {
    if (everyXHours != null) {
      return everyXHours(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$EveryXHoursImplToJson(
      this,
    );
  }
}

abstract class EveryXHours implements DoseSchedule {
  const factory EveryXHours(
      {required final String timezoneId,
      required final DateTime startDate,
      required final int graceMinutes,
      required final int snoozeMinutes,
      required final int repeatEveryMinutes,
      required final int maxRepeats,
      required final int hours,
      final List<DateTime> additionalOccurrences,
      final DateTime? endDate,
      final int? totalDoses}) = _$EveryXHoursImpl;

  factory EveryXHours.fromJson(Map<String, dynamic> json) =
      _$EveryXHoursImpl.fromJson;

  @override
  String get timezoneId;
  @override
  DateTime get startDate;
  @override
  int get graceMinutes;
  @override
  int get snoozeMinutes;
  @override
  int get repeatEveryMinutes;
  @override
  int get maxRepeats;
  int get hours;
  List<DateTime> get additionalOccurrences;
  @override
  DateTime? get endDate;
  @override
  int? get totalDoses;
  @override
  @JsonKey(ignore: true)
  _$$EveryXHoursImplCopyWith<_$EveryXHoursImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$EveryXDaysImplCopyWith<$Res>
    implements $DoseScheduleCopyWith<$Res> {
  factory _$$EveryXDaysImplCopyWith(
          _$EveryXDaysImpl value, $Res Function(_$EveryXDaysImpl) then) =
      __$$EveryXDaysImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String timezoneId,
      DateTime startDate,
      int graceMinutes,
      int snoozeMinutes,
      int repeatEveryMinutes,
      int maxRepeats,
      int days,
      List<String> timesOfDay,
      List<DateTime> additionalOccurrences,
      DateTime? endDate,
      int? totalDoses});
}

/// @nodoc
class __$$EveryXDaysImplCopyWithImpl<$Res>
    extends _$DoseScheduleCopyWithImpl<$Res, _$EveryXDaysImpl>
    implements _$$EveryXDaysImplCopyWith<$Res> {
  __$$EveryXDaysImplCopyWithImpl(
      _$EveryXDaysImpl _value, $Res Function(_$EveryXDaysImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezoneId = null,
    Object? startDate = null,
    Object? graceMinutes = null,
    Object? snoozeMinutes = null,
    Object? repeatEveryMinutes = null,
    Object? maxRepeats = null,
    Object? days = null,
    Object? timesOfDay = null,
    Object? additionalOccurrences = null,
    Object? endDate = freezed,
    Object? totalDoses = freezed,
  }) {
    return _then(_$EveryXDaysImpl(
      timezoneId: null == timezoneId
          ? _value.timezoneId
          : timezoneId // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      graceMinutes: null == graceMinutes
          ? _value.graceMinutes
          : graceMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      snoozeMinutes: null == snoozeMinutes
          ? _value.snoozeMinutes
          : snoozeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      repeatEveryMinutes: null == repeatEveryMinutes
          ? _value.repeatEveryMinutes
          : repeatEveryMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      maxRepeats: null == maxRepeats
          ? _value.maxRepeats
          : maxRepeats // ignore: cast_nullable_to_non_nullable
              as int,
      days: null == days
          ? _value.days
          : days // ignore: cast_nullable_to_non_nullable
              as int,
      timesOfDay: null == timesOfDay
          ? _value._timesOfDay
          : timesOfDay // ignore: cast_nullable_to_non_nullable
              as List<String>,
      additionalOccurrences: null == additionalOccurrences
          ? _value._additionalOccurrences
          : additionalOccurrences // ignore: cast_nullable_to_non_nullable
              as List<DateTime>,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalDoses: freezed == totalDoses
          ? _value.totalDoses
          : totalDoses // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EveryXDaysImpl implements EveryXDays {
  const _$EveryXDaysImpl(
      {required this.timezoneId,
      required this.startDate,
      required this.graceMinutes,
      required this.snoozeMinutes,
      required this.repeatEveryMinutes,
      required this.maxRepeats,
      required this.days,
      required final List<String> timesOfDay,
      final List<DateTime> additionalOccurrences = const [],
      this.endDate,
      this.totalDoses,
      final String? $type})
      : _timesOfDay = timesOfDay,
        _additionalOccurrences = additionalOccurrences,
        $type = $type ?? 'everyXDays';

  factory _$EveryXDaysImpl.fromJson(Map<String, dynamic> json) =>
      _$$EveryXDaysImplFromJson(json);

  @override
  final String timezoneId;
  @override
  final DateTime startDate;
  @override
  final int graceMinutes;
  @override
  final int snoozeMinutes;
  @override
  final int repeatEveryMinutes;
  @override
  final int maxRepeats;
  @override
  final int days;
  final List<String> _timesOfDay;
  @override
  List<String> get timesOfDay {
    if (_timesOfDay is EqualUnmodifiableListView) return _timesOfDay;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_timesOfDay);
  }

  final List<DateTime> _additionalOccurrences;
  @override
  @JsonKey()
  List<DateTime> get additionalOccurrences {
    if (_additionalOccurrences is EqualUnmodifiableListView)
      return _additionalOccurrences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_additionalOccurrences);
  }

  @override
  final DateTime? endDate;
  @override
  final int? totalDoses;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'DoseSchedule.everyXDays(timezoneId: $timezoneId, startDate: $startDate, graceMinutes: $graceMinutes, snoozeMinutes: $snoozeMinutes, repeatEveryMinutes: $repeatEveryMinutes, maxRepeats: $maxRepeats, days: $days, timesOfDay: $timesOfDay, additionalOccurrences: $additionalOccurrences, endDate: $endDate, totalDoses: $totalDoses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EveryXDaysImpl &&
            (identical(other.timezoneId, timezoneId) ||
                other.timezoneId == timezoneId) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.graceMinutes, graceMinutes) ||
                other.graceMinutes == graceMinutes) &&
            (identical(other.snoozeMinutes, snoozeMinutes) ||
                other.snoozeMinutes == snoozeMinutes) &&
            (identical(other.repeatEveryMinutes, repeatEveryMinutes) ||
                other.repeatEveryMinutes == repeatEveryMinutes) &&
            (identical(other.maxRepeats, maxRepeats) ||
                other.maxRepeats == maxRepeats) &&
            (identical(other.days, days) || other.days == days) &&
            const DeepCollectionEquality()
                .equals(other._timesOfDay, _timesOfDay) &&
            const DeepCollectionEquality()
                .equals(other._additionalOccurrences, _additionalOccurrences) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalDoses, totalDoses) ||
                other.totalDoses == totalDoses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      timezoneId,
      startDate,
      graceMinutes,
      snoozeMinutes,
      repeatEveryMinutes,
      maxRepeats,
      days,
      const DeepCollectionEquality().hash(_timesOfDay),
      const DeepCollectionEquality().hash(_additionalOccurrences),
      endDate,
      totalDoses);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EveryXDaysImplCopyWith<_$EveryXDaysImpl> get copyWith =>
      __$$EveryXDaysImplCopyWithImpl<_$EveryXDaysImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        dailyTimes,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        specificWeekdays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXHours,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXDays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        cyclePattern,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        asNeeded,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)
        selectedDates,
  }) {
    return everyXDays(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        days,
        timesOfDay,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
  }) {
    return everyXDays?.call(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        days,
        timesOfDay,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
    required TResult orElse(),
  }) {
    if (everyXDays != null) {
      return everyXDays(
          timezoneId,
          startDate,
          graceMinutes,
          snoozeMinutes,
          repeatEveryMinutes,
          maxRepeats,
          days,
          timesOfDay,
          additionalOccurrences,
          endDate,
          totalDoses);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DailyTimes value) dailyTimes,
    required TResult Function(SpecificWeekdays value) specificWeekdays,
    required TResult Function(EveryXHours value) everyXHours,
    required TResult Function(EveryXDays value) everyXDays,
    required TResult Function(CyclePattern value) cyclePattern,
    required TResult Function(AsNeeded value) asNeeded,
    required TResult Function(SelectedDates value) selectedDates,
  }) {
    return everyXDays(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DailyTimes value)? dailyTimes,
    TResult? Function(SpecificWeekdays value)? specificWeekdays,
    TResult? Function(EveryXHours value)? everyXHours,
    TResult? Function(EveryXDays value)? everyXDays,
    TResult? Function(CyclePattern value)? cyclePattern,
    TResult? Function(AsNeeded value)? asNeeded,
    TResult? Function(SelectedDates value)? selectedDates,
  }) {
    return everyXDays?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DailyTimes value)? dailyTimes,
    TResult Function(SpecificWeekdays value)? specificWeekdays,
    TResult Function(EveryXHours value)? everyXHours,
    TResult Function(EveryXDays value)? everyXDays,
    TResult Function(CyclePattern value)? cyclePattern,
    TResult Function(AsNeeded value)? asNeeded,
    TResult Function(SelectedDates value)? selectedDates,
    required TResult orElse(),
  }) {
    if (everyXDays != null) {
      return everyXDays(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$EveryXDaysImplToJson(
      this,
    );
  }
}

abstract class EveryXDays implements DoseSchedule {
  const factory EveryXDays(
      {required final String timezoneId,
      required final DateTime startDate,
      required final int graceMinutes,
      required final int snoozeMinutes,
      required final int repeatEveryMinutes,
      required final int maxRepeats,
      required final int days,
      required final List<String> timesOfDay,
      final List<DateTime> additionalOccurrences,
      final DateTime? endDate,
      final int? totalDoses}) = _$EveryXDaysImpl;

  factory EveryXDays.fromJson(Map<String, dynamic> json) =
      _$EveryXDaysImpl.fromJson;

  @override
  String get timezoneId;
  @override
  DateTime get startDate;
  @override
  int get graceMinutes;
  @override
  int get snoozeMinutes;
  @override
  int get repeatEveryMinutes;
  @override
  int get maxRepeats;
  int get days;
  List<String> get timesOfDay;
  List<DateTime> get additionalOccurrences;
  @override
  DateTime? get endDate;
  @override
  int? get totalDoses;
  @override
  @JsonKey(ignore: true)
  _$$EveryXDaysImplCopyWith<_$EveryXDaysImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CyclePatternImplCopyWith<$Res>
    implements $DoseScheduleCopyWith<$Res> {
  factory _$$CyclePatternImplCopyWith(
          _$CyclePatternImpl value, $Res Function(_$CyclePatternImpl) then) =
      __$$CyclePatternImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String timezoneId,
      DateTime startDate,
      int graceMinutes,
      int snoozeMinutes,
      int repeatEveryMinutes,
      int maxRepeats,
      int daysOn,
      int daysOff,
      List<String> timesOfDay,
      List<DateTime> additionalOccurrences,
      DateTime? endDate,
      int? totalDoses});
}

/// @nodoc
class __$$CyclePatternImplCopyWithImpl<$Res>
    extends _$DoseScheduleCopyWithImpl<$Res, _$CyclePatternImpl>
    implements _$$CyclePatternImplCopyWith<$Res> {
  __$$CyclePatternImplCopyWithImpl(
      _$CyclePatternImpl _value, $Res Function(_$CyclePatternImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezoneId = null,
    Object? startDate = null,
    Object? graceMinutes = null,
    Object? snoozeMinutes = null,
    Object? repeatEveryMinutes = null,
    Object? maxRepeats = null,
    Object? daysOn = null,
    Object? daysOff = null,
    Object? timesOfDay = null,
    Object? additionalOccurrences = null,
    Object? endDate = freezed,
    Object? totalDoses = freezed,
  }) {
    return _then(_$CyclePatternImpl(
      timezoneId: null == timezoneId
          ? _value.timezoneId
          : timezoneId // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      graceMinutes: null == graceMinutes
          ? _value.graceMinutes
          : graceMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      snoozeMinutes: null == snoozeMinutes
          ? _value.snoozeMinutes
          : snoozeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      repeatEveryMinutes: null == repeatEveryMinutes
          ? _value.repeatEveryMinutes
          : repeatEveryMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      maxRepeats: null == maxRepeats
          ? _value.maxRepeats
          : maxRepeats // ignore: cast_nullable_to_non_nullable
              as int,
      daysOn: null == daysOn
          ? _value.daysOn
          : daysOn // ignore: cast_nullable_to_non_nullable
              as int,
      daysOff: null == daysOff
          ? _value.daysOff
          : daysOff // ignore: cast_nullable_to_non_nullable
              as int,
      timesOfDay: null == timesOfDay
          ? _value._timesOfDay
          : timesOfDay // ignore: cast_nullable_to_non_nullable
              as List<String>,
      additionalOccurrences: null == additionalOccurrences
          ? _value._additionalOccurrences
          : additionalOccurrences // ignore: cast_nullable_to_non_nullable
              as List<DateTime>,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalDoses: freezed == totalDoses
          ? _value.totalDoses
          : totalDoses // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CyclePatternImpl implements CyclePattern {
  const _$CyclePatternImpl(
      {required this.timezoneId,
      required this.startDate,
      required this.graceMinutes,
      required this.snoozeMinutes,
      required this.repeatEveryMinutes,
      required this.maxRepeats,
      required this.daysOn,
      required this.daysOff,
      required final List<String> timesOfDay,
      final List<DateTime> additionalOccurrences = const [],
      this.endDate,
      this.totalDoses,
      final String? $type})
      : _timesOfDay = timesOfDay,
        _additionalOccurrences = additionalOccurrences,
        $type = $type ?? 'cyclePattern';

  factory _$CyclePatternImpl.fromJson(Map<String, dynamic> json) =>
      _$$CyclePatternImplFromJson(json);

  @override
  final String timezoneId;
  @override
  final DateTime startDate;
  @override
  final int graceMinutes;
  @override
  final int snoozeMinutes;
  @override
  final int repeatEveryMinutes;
  @override
  final int maxRepeats;
  @override
  final int daysOn;
  @override
  final int daysOff;
  final List<String> _timesOfDay;
  @override
  List<String> get timesOfDay {
    if (_timesOfDay is EqualUnmodifiableListView) return _timesOfDay;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_timesOfDay);
  }

  final List<DateTime> _additionalOccurrences;
  @override
  @JsonKey()
  List<DateTime> get additionalOccurrences {
    if (_additionalOccurrences is EqualUnmodifiableListView)
      return _additionalOccurrences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_additionalOccurrences);
  }

  @override
  final DateTime? endDate;
  @override
  final int? totalDoses;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'DoseSchedule.cyclePattern(timezoneId: $timezoneId, startDate: $startDate, graceMinutes: $graceMinutes, snoozeMinutes: $snoozeMinutes, repeatEveryMinutes: $repeatEveryMinutes, maxRepeats: $maxRepeats, daysOn: $daysOn, daysOff: $daysOff, timesOfDay: $timesOfDay, additionalOccurrences: $additionalOccurrences, endDate: $endDate, totalDoses: $totalDoses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CyclePatternImpl &&
            (identical(other.timezoneId, timezoneId) ||
                other.timezoneId == timezoneId) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.graceMinutes, graceMinutes) ||
                other.graceMinutes == graceMinutes) &&
            (identical(other.snoozeMinutes, snoozeMinutes) ||
                other.snoozeMinutes == snoozeMinutes) &&
            (identical(other.repeatEveryMinutes, repeatEveryMinutes) ||
                other.repeatEveryMinutes == repeatEveryMinutes) &&
            (identical(other.maxRepeats, maxRepeats) ||
                other.maxRepeats == maxRepeats) &&
            (identical(other.daysOn, daysOn) || other.daysOn == daysOn) &&
            (identical(other.daysOff, daysOff) || other.daysOff == daysOff) &&
            const DeepCollectionEquality()
                .equals(other._timesOfDay, _timesOfDay) &&
            const DeepCollectionEquality()
                .equals(other._additionalOccurrences, _additionalOccurrences) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalDoses, totalDoses) ||
                other.totalDoses == totalDoses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      timezoneId,
      startDate,
      graceMinutes,
      snoozeMinutes,
      repeatEveryMinutes,
      maxRepeats,
      daysOn,
      daysOff,
      const DeepCollectionEquality().hash(_timesOfDay),
      const DeepCollectionEquality().hash(_additionalOccurrences),
      endDate,
      totalDoses);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CyclePatternImplCopyWith<_$CyclePatternImpl> get copyWith =>
      __$$CyclePatternImplCopyWithImpl<_$CyclePatternImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        dailyTimes,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        specificWeekdays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXHours,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXDays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        cyclePattern,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        asNeeded,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)
        selectedDates,
  }) {
    return cyclePattern(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        daysOn,
        daysOff,
        timesOfDay,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
  }) {
    return cyclePattern?.call(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        daysOn,
        daysOff,
        timesOfDay,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
    required TResult orElse(),
  }) {
    if (cyclePattern != null) {
      return cyclePattern(
          timezoneId,
          startDate,
          graceMinutes,
          snoozeMinutes,
          repeatEveryMinutes,
          maxRepeats,
          daysOn,
          daysOff,
          timesOfDay,
          additionalOccurrences,
          endDate,
          totalDoses);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DailyTimes value) dailyTimes,
    required TResult Function(SpecificWeekdays value) specificWeekdays,
    required TResult Function(EveryXHours value) everyXHours,
    required TResult Function(EveryXDays value) everyXDays,
    required TResult Function(CyclePattern value) cyclePattern,
    required TResult Function(AsNeeded value) asNeeded,
    required TResult Function(SelectedDates value) selectedDates,
  }) {
    return cyclePattern(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DailyTimes value)? dailyTimes,
    TResult? Function(SpecificWeekdays value)? specificWeekdays,
    TResult? Function(EveryXHours value)? everyXHours,
    TResult? Function(EveryXDays value)? everyXDays,
    TResult? Function(CyclePattern value)? cyclePattern,
    TResult? Function(AsNeeded value)? asNeeded,
    TResult? Function(SelectedDates value)? selectedDates,
  }) {
    return cyclePattern?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DailyTimes value)? dailyTimes,
    TResult Function(SpecificWeekdays value)? specificWeekdays,
    TResult Function(EveryXHours value)? everyXHours,
    TResult Function(EveryXDays value)? everyXDays,
    TResult Function(CyclePattern value)? cyclePattern,
    TResult Function(AsNeeded value)? asNeeded,
    TResult Function(SelectedDates value)? selectedDates,
    required TResult orElse(),
  }) {
    if (cyclePattern != null) {
      return cyclePattern(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CyclePatternImplToJson(
      this,
    );
  }
}

abstract class CyclePattern implements DoseSchedule {
  const factory CyclePattern(
      {required final String timezoneId,
      required final DateTime startDate,
      required final int graceMinutes,
      required final int snoozeMinutes,
      required final int repeatEveryMinutes,
      required final int maxRepeats,
      required final int daysOn,
      required final int daysOff,
      required final List<String> timesOfDay,
      final List<DateTime> additionalOccurrences,
      final DateTime? endDate,
      final int? totalDoses}) = _$CyclePatternImpl;

  factory CyclePattern.fromJson(Map<String, dynamic> json) =
      _$CyclePatternImpl.fromJson;

  @override
  String get timezoneId;
  @override
  DateTime get startDate;
  @override
  int get graceMinutes;
  @override
  int get snoozeMinutes;
  @override
  int get repeatEveryMinutes;
  @override
  int get maxRepeats;
  int get daysOn;
  int get daysOff;
  List<String> get timesOfDay;
  List<DateTime> get additionalOccurrences;
  @override
  DateTime? get endDate;
  @override
  int? get totalDoses;
  @override
  @JsonKey(ignore: true)
  _$$CyclePatternImplCopyWith<_$CyclePatternImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AsNeededImplCopyWith<$Res>
    implements $DoseScheduleCopyWith<$Res> {
  factory _$$AsNeededImplCopyWith(
          _$AsNeededImpl value, $Res Function(_$AsNeededImpl) then) =
      __$$AsNeededImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String timezoneId,
      DateTime startDate,
      int graceMinutes,
      int snoozeMinutes,
      int repeatEveryMinutes,
      int maxRepeats,
      int minHoursBetweenDoses,
      List<DateTime> additionalOccurrences,
      DateTime? endDate,
      int? totalDoses});
}

/// @nodoc
class __$$AsNeededImplCopyWithImpl<$Res>
    extends _$DoseScheduleCopyWithImpl<$Res, _$AsNeededImpl>
    implements _$$AsNeededImplCopyWith<$Res> {
  __$$AsNeededImplCopyWithImpl(
      _$AsNeededImpl _value, $Res Function(_$AsNeededImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezoneId = null,
    Object? startDate = null,
    Object? graceMinutes = null,
    Object? snoozeMinutes = null,
    Object? repeatEveryMinutes = null,
    Object? maxRepeats = null,
    Object? minHoursBetweenDoses = null,
    Object? additionalOccurrences = null,
    Object? endDate = freezed,
    Object? totalDoses = freezed,
  }) {
    return _then(_$AsNeededImpl(
      timezoneId: null == timezoneId
          ? _value.timezoneId
          : timezoneId // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      graceMinutes: null == graceMinutes
          ? _value.graceMinutes
          : graceMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      snoozeMinutes: null == snoozeMinutes
          ? _value.snoozeMinutes
          : snoozeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      repeatEveryMinutes: null == repeatEveryMinutes
          ? _value.repeatEveryMinutes
          : repeatEveryMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      maxRepeats: null == maxRepeats
          ? _value.maxRepeats
          : maxRepeats // ignore: cast_nullable_to_non_nullable
              as int,
      minHoursBetweenDoses: null == minHoursBetweenDoses
          ? _value.minHoursBetweenDoses
          : minHoursBetweenDoses // ignore: cast_nullable_to_non_nullable
              as int,
      additionalOccurrences: null == additionalOccurrences
          ? _value._additionalOccurrences
          : additionalOccurrences // ignore: cast_nullable_to_non_nullable
              as List<DateTime>,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalDoses: freezed == totalDoses
          ? _value.totalDoses
          : totalDoses // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AsNeededImpl implements AsNeeded {
  const _$AsNeededImpl(
      {required this.timezoneId,
      required this.startDate,
      required this.graceMinutes,
      required this.snoozeMinutes,
      required this.repeatEveryMinutes,
      required this.maxRepeats,
      required this.minHoursBetweenDoses,
      final List<DateTime> additionalOccurrences = const [],
      this.endDate,
      this.totalDoses,
      final String? $type})
      : _additionalOccurrences = additionalOccurrences,
        $type = $type ?? 'asNeeded';

  factory _$AsNeededImpl.fromJson(Map<String, dynamic> json) =>
      _$$AsNeededImplFromJson(json);

  @override
  final String timezoneId;
  @override
  final DateTime startDate;
  @override
  final int graceMinutes;
  @override
  final int snoozeMinutes;
  @override
  final int repeatEveryMinutes;
  @override
  final int maxRepeats;
  @override
  final int minHoursBetweenDoses;
  final List<DateTime> _additionalOccurrences;
  @override
  @JsonKey()
  List<DateTime> get additionalOccurrences {
    if (_additionalOccurrences is EqualUnmodifiableListView)
      return _additionalOccurrences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_additionalOccurrences);
  }

  @override
  final DateTime? endDate;
  @override
  final int? totalDoses;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'DoseSchedule.asNeeded(timezoneId: $timezoneId, startDate: $startDate, graceMinutes: $graceMinutes, snoozeMinutes: $snoozeMinutes, repeatEveryMinutes: $repeatEveryMinutes, maxRepeats: $maxRepeats, minHoursBetweenDoses: $minHoursBetweenDoses, additionalOccurrences: $additionalOccurrences, endDate: $endDate, totalDoses: $totalDoses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AsNeededImpl &&
            (identical(other.timezoneId, timezoneId) ||
                other.timezoneId == timezoneId) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.graceMinutes, graceMinutes) ||
                other.graceMinutes == graceMinutes) &&
            (identical(other.snoozeMinutes, snoozeMinutes) ||
                other.snoozeMinutes == snoozeMinutes) &&
            (identical(other.repeatEveryMinutes, repeatEveryMinutes) ||
                other.repeatEveryMinutes == repeatEveryMinutes) &&
            (identical(other.maxRepeats, maxRepeats) ||
                other.maxRepeats == maxRepeats) &&
            (identical(other.minHoursBetweenDoses, minHoursBetweenDoses) ||
                other.minHoursBetweenDoses == minHoursBetweenDoses) &&
            const DeepCollectionEquality()
                .equals(other._additionalOccurrences, _additionalOccurrences) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalDoses, totalDoses) ||
                other.totalDoses == totalDoses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      timezoneId,
      startDate,
      graceMinutes,
      snoozeMinutes,
      repeatEveryMinutes,
      maxRepeats,
      minHoursBetweenDoses,
      const DeepCollectionEquality().hash(_additionalOccurrences),
      endDate,
      totalDoses);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AsNeededImplCopyWith<_$AsNeededImpl> get copyWith =>
      __$$AsNeededImplCopyWithImpl<_$AsNeededImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        dailyTimes,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        specificWeekdays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXHours,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXDays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        cyclePattern,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        asNeeded,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)
        selectedDates,
  }) {
    return asNeeded(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        minHoursBetweenDoses,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
  }) {
    return asNeeded?.call(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        minHoursBetweenDoses,
        additionalOccurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
    required TResult orElse(),
  }) {
    if (asNeeded != null) {
      return asNeeded(
          timezoneId,
          startDate,
          graceMinutes,
          snoozeMinutes,
          repeatEveryMinutes,
          maxRepeats,
          minHoursBetweenDoses,
          additionalOccurrences,
          endDate,
          totalDoses);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DailyTimes value) dailyTimes,
    required TResult Function(SpecificWeekdays value) specificWeekdays,
    required TResult Function(EveryXHours value) everyXHours,
    required TResult Function(EveryXDays value) everyXDays,
    required TResult Function(CyclePattern value) cyclePattern,
    required TResult Function(AsNeeded value) asNeeded,
    required TResult Function(SelectedDates value) selectedDates,
  }) {
    return asNeeded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DailyTimes value)? dailyTimes,
    TResult? Function(SpecificWeekdays value)? specificWeekdays,
    TResult? Function(EveryXHours value)? everyXHours,
    TResult? Function(EveryXDays value)? everyXDays,
    TResult? Function(CyclePattern value)? cyclePattern,
    TResult? Function(AsNeeded value)? asNeeded,
    TResult? Function(SelectedDates value)? selectedDates,
  }) {
    return asNeeded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DailyTimes value)? dailyTimes,
    TResult Function(SpecificWeekdays value)? specificWeekdays,
    TResult Function(EveryXHours value)? everyXHours,
    TResult Function(EveryXDays value)? everyXDays,
    TResult Function(CyclePattern value)? cyclePattern,
    TResult Function(AsNeeded value)? asNeeded,
    TResult Function(SelectedDates value)? selectedDates,
    required TResult orElse(),
  }) {
    if (asNeeded != null) {
      return asNeeded(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$AsNeededImplToJson(
      this,
    );
  }
}

abstract class AsNeeded implements DoseSchedule {
  const factory AsNeeded(
      {required final String timezoneId,
      required final DateTime startDate,
      required final int graceMinutes,
      required final int snoozeMinutes,
      required final int repeatEveryMinutes,
      required final int maxRepeats,
      required final int minHoursBetweenDoses,
      final List<DateTime> additionalOccurrences,
      final DateTime? endDate,
      final int? totalDoses}) = _$AsNeededImpl;

  factory AsNeeded.fromJson(Map<String, dynamic> json) =
      _$AsNeededImpl.fromJson;

  @override
  String get timezoneId;
  @override
  DateTime get startDate;
  @override
  int get graceMinutes;
  @override
  int get snoozeMinutes;
  @override
  int get repeatEveryMinutes;
  @override
  int get maxRepeats;
  int get minHoursBetweenDoses;
  List<DateTime> get additionalOccurrences;
  @override
  DateTime? get endDate;
  @override
  int? get totalDoses;
  @override
  @JsonKey(ignore: true)
  _$$AsNeededImplCopyWith<_$AsNeededImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectedDatesImplCopyWith<$Res>
    implements $DoseScheduleCopyWith<$Res> {
  factory _$$SelectedDatesImplCopyWith(
          _$SelectedDatesImpl value, $Res Function(_$SelectedDatesImpl) then) =
      __$$SelectedDatesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String timezoneId,
      DateTime startDate,
      int graceMinutes,
      int snoozeMinutes,
      int repeatEveryMinutes,
      int maxRepeats,
      List<DateTime> occurrences,
      DateTime? endDate,
      int? totalDoses});
}

/// @nodoc
class __$$SelectedDatesImplCopyWithImpl<$Res>
    extends _$DoseScheduleCopyWithImpl<$Res, _$SelectedDatesImpl>
    implements _$$SelectedDatesImplCopyWith<$Res> {
  __$$SelectedDatesImplCopyWithImpl(
      _$SelectedDatesImpl _value, $Res Function(_$SelectedDatesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezoneId = null,
    Object? startDate = null,
    Object? graceMinutes = null,
    Object? snoozeMinutes = null,
    Object? repeatEveryMinutes = null,
    Object? maxRepeats = null,
    Object? occurrences = null,
    Object? endDate = freezed,
    Object? totalDoses = freezed,
  }) {
    return _then(_$SelectedDatesImpl(
      timezoneId: null == timezoneId
          ? _value.timezoneId
          : timezoneId // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      graceMinutes: null == graceMinutes
          ? _value.graceMinutes
          : graceMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      snoozeMinutes: null == snoozeMinutes
          ? _value.snoozeMinutes
          : snoozeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      repeatEveryMinutes: null == repeatEveryMinutes
          ? _value.repeatEveryMinutes
          : repeatEveryMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      maxRepeats: null == maxRepeats
          ? _value.maxRepeats
          : maxRepeats // ignore: cast_nullable_to_non_nullable
              as int,
      occurrences: null == occurrences
          ? _value._occurrences
          : occurrences // ignore: cast_nullable_to_non_nullable
              as List<DateTime>,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalDoses: freezed == totalDoses
          ? _value.totalDoses
          : totalDoses // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SelectedDatesImpl implements SelectedDates {
  const _$SelectedDatesImpl(
      {required this.timezoneId,
      required this.startDate,
      required this.graceMinutes,
      required this.snoozeMinutes,
      required this.repeatEveryMinutes,
      required this.maxRepeats,
      required final List<DateTime> occurrences,
      this.endDate,
      this.totalDoses,
      final String? $type})
      : _occurrences = occurrences,
        $type = $type ?? 'selectedDates';

  factory _$SelectedDatesImpl.fromJson(Map<String, dynamic> json) =>
      _$$SelectedDatesImplFromJson(json);

  @override
  final String timezoneId;
  @override
  final DateTime startDate;
  @override
  final int graceMinutes;
  @override
  final int snoozeMinutes;
  @override
  final int repeatEveryMinutes;
  @override
  final int maxRepeats;
  final List<DateTime> _occurrences;
  @override
  List<DateTime> get occurrences {
    if (_occurrences is EqualUnmodifiableListView) return _occurrences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_occurrences);
  }

  @override
  final DateTime? endDate;
  @override
  final int? totalDoses;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'DoseSchedule.selectedDates(timezoneId: $timezoneId, startDate: $startDate, graceMinutes: $graceMinutes, snoozeMinutes: $snoozeMinutes, repeatEveryMinutes: $repeatEveryMinutes, maxRepeats: $maxRepeats, occurrences: $occurrences, endDate: $endDate, totalDoses: $totalDoses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectedDatesImpl &&
            (identical(other.timezoneId, timezoneId) ||
                other.timezoneId == timezoneId) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.graceMinutes, graceMinutes) ||
                other.graceMinutes == graceMinutes) &&
            (identical(other.snoozeMinutes, snoozeMinutes) ||
                other.snoozeMinutes == snoozeMinutes) &&
            (identical(other.repeatEveryMinutes, repeatEveryMinutes) ||
                other.repeatEveryMinutes == repeatEveryMinutes) &&
            (identical(other.maxRepeats, maxRepeats) ||
                other.maxRepeats == maxRepeats) &&
            const DeepCollectionEquality()
                .equals(other._occurrences, _occurrences) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalDoses, totalDoses) ||
                other.totalDoses == totalDoses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      timezoneId,
      startDate,
      graceMinutes,
      snoozeMinutes,
      repeatEveryMinutes,
      maxRepeats,
      const DeepCollectionEquality().hash(_occurrences),
      endDate,
      totalDoses);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectedDatesImplCopyWith<_$SelectedDatesImpl> get copyWith =>
      __$$SelectedDatesImplCopyWithImpl<_$SelectedDatesImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        dailyTimes,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        specificWeekdays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXHours,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        everyXDays,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        cyclePattern,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)
        asNeeded,
    required TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)
        selectedDates,
  }) {
    return selectedDates(timezoneId, startDate, graceMinutes, snoozeMinutes,
        repeatEveryMinutes, maxRepeats, occurrences, endDate, totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult? Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
  }) {
    return selectedDates?.call(
        timezoneId,
        startDate,
        graceMinutes,
        snoozeMinutes,
        repeatEveryMinutes,
        maxRepeats,
        occurrences,
        endDate,
        totalDoses);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        dailyTimes,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<int> weekdays,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        specificWeekdays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int hours,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXHours,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int days,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        everyXDays,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int daysOn,
            int daysOff,
            List<String> timesOfDay,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        cyclePattern,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            int minHoursBetweenDoses,
            List<DateTime> additionalOccurrences,
            DateTime? endDate,
            int? totalDoses)?
        asNeeded,
    TResult Function(
            String timezoneId,
            DateTime startDate,
            int graceMinutes,
            int snoozeMinutes,
            int repeatEveryMinutes,
            int maxRepeats,
            List<DateTime> occurrences,
            DateTime? endDate,
            int? totalDoses)?
        selectedDates,
    required TResult orElse(),
  }) {
    if (selectedDates != null) {
      return selectedDates(timezoneId, startDate, graceMinutes, snoozeMinutes,
          repeatEveryMinutes, maxRepeats, occurrences, endDate, totalDoses);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DailyTimes value) dailyTimes,
    required TResult Function(SpecificWeekdays value) specificWeekdays,
    required TResult Function(EveryXHours value) everyXHours,
    required TResult Function(EveryXDays value) everyXDays,
    required TResult Function(CyclePattern value) cyclePattern,
    required TResult Function(AsNeeded value) asNeeded,
    required TResult Function(SelectedDates value) selectedDates,
  }) {
    return selectedDates(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DailyTimes value)? dailyTimes,
    TResult? Function(SpecificWeekdays value)? specificWeekdays,
    TResult? Function(EveryXHours value)? everyXHours,
    TResult? Function(EveryXDays value)? everyXDays,
    TResult? Function(CyclePattern value)? cyclePattern,
    TResult? Function(AsNeeded value)? asNeeded,
    TResult? Function(SelectedDates value)? selectedDates,
  }) {
    return selectedDates?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DailyTimes value)? dailyTimes,
    TResult Function(SpecificWeekdays value)? specificWeekdays,
    TResult Function(EveryXHours value)? everyXHours,
    TResult Function(EveryXDays value)? everyXDays,
    TResult Function(CyclePattern value)? cyclePattern,
    TResult Function(AsNeeded value)? asNeeded,
    TResult Function(SelectedDates value)? selectedDates,
    required TResult orElse(),
  }) {
    if (selectedDates != null) {
      return selectedDates(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$SelectedDatesImplToJson(
      this,
    );
  }
}

abstract class SelectedDates implements DoseSchedule {
  const factory SelectedDates(
      {required final String timezoneId,
      required final DateTime startDate,
      required final int graceMinutes,
      required final int snoozeMinutes,
      required final int repeatEveryMinutes,
      required final int maxRepeats,
      required final List<DateTime> occurrences,
      final DateTime? endDate,
      final int? totalDoses}) = _$SelectedDatesImpl;

  factory SelectedDates.fromJson(Map<String, dynamic> json) =
      _$SelectedDatesImpl.fromJson;

  @override
  String get timezoneId;
  @override
  DateTime get startDate;
  @override
  int get graceMinutes;
  @override
  int get snoozeMinutes;
  @override
  int get repeatEveryMinutes;
  @override
  int get maxRepeats;
  List<DateTime> get occurrences;
  @override
  DateTime? get endDate;
  @override
  int? get totalDoses;
  @override
  @JsonKey(ignore: true)
  _$$SelectedDatesImplCopyWith<_$SelectedDatesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
