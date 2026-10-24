// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dose_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DailyTimesImpl _$$DailyTimesImplFromJson(Map<String, dynamic> json) =>
    _$DailyTimesImpl(
      timezoneId: json['timezoneId'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      graceMinutes: (json['graceMinutes'] as num).toInt(),
      snoozeMinutes: (json['snoozeMinutes'] as num).toInt(),
      repeatEveryMinutes: (json['repeatEveryMinutes'] as num).toInt(),
      maxRepeats: (json['maxRepeats'] as num).toInt(),
      timesOfDay: (json['timesOfDay'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      additionalOccurrences: (json['additionalOccurrences'] as List<dynamic>?)
              ?.map((e) => DateTime.parse(e as String))
              .toList() ??
          const [],
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      totalDoses: (json['totalDoses'] as num?)?.toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$DailyTimesImplToJson(_$DailyTimesImpl instance) =>
    <String, dynamic>{
      'timezoneId': instance.timezoneId,
      'startDate': instance.startDate.toIso8601String(),
      'graceMinutes': instance.graceMinutes,
      'snoozeMinutes': instance.snoozeMinutes,
      'repeatEveryMinutes': instance.repeatEveryMinutes,
      'maxRepeats': instance.maxRepeats,
      'timesOfDay': instance.timesOfDay,
      'additionalOccurrences': instance.additionalOccurrences
          .map((e) => e.toIso8601String())
          .toList(),
      'endDate': instance.endDate?.toIso8601String(),
      'totalDoses': instance.totalDoses,
      'runtimeType': instance.$type,
    };

_$SpecificWeekdaysImpl _$$SpecificWeekdaysImplFromJson(
        Map<String, dynamic> json) =>
    _$SpecificWeekdaysImpl(
      timezoneId: json['timezoneId'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      graceMinutes: (json['graceMinutes'] as num).toInt(),
      snoozeMinutes: (json['snoozeMinutes'] as num).toInt(),
      repeatEveryMinutes: (json['repeatEveryMinutes'] as num).toInt(),
      maxRepeats: (json['maxRepeats'] as num).toInt(),
      weekdays: (json['weekdays'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      timesOfDay: (json['timesOfDay'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      additionalOccurrences: (json['additionalOccurrences'] as List<dynamic>?)
              ?.map((e) => DateTime.parse(e as String))
              .toList() ??
          const [],
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      totalDoses: (json['totalDoses'] as num?)?.toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$SpecificWeekdaysImplToJson(
        _$SpecificWeekdaysImpl instance) =>
    <String, dynamic>{
      'timezoneId': instance.timezoneId,
      'startDate': instance.startDate.toIso8601String(),
      'graceMinutes': instance.graceMinutes,
      'snoozeMinutes': instance.snoozeMinutes,
      'repeatEveryMinutes': instance.repeatEveryMinutes,
      'maxRepeats': instance.maxRepeats,
      'weekdays': instance.weekdays,
      'timesOfDay': instance.timesOfDay,
      'additionalOccurrences': instance.additionalOccurrences
          .map((e) => e.toIso8601String())
          .toList(),
      'endDate': instance.endDate?.toIso8601String(),
      'totalDoses': instance.totalDoses,
      'runtimeType': instance.$type,
    };

_$EveryXHoursImpl _$$EveryXHoursImplFromJson(Map<String, dynamic> json) =>
    _$EveryXHoursImpl(
      timezoneId: json['timezoneId'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      graceMinutes: (json['graceMinutes'] as num).toInt(),
      snoozeMinutes: (json['snoozeMinutes'] as num).toInt(),
      repeatEveryMinutes: (json['repeatEveryMinutes'] as num).toInt(),
      maxRepeats: (json['maxRepeats'] as num).toInt(),
      hours: (json['hours'] as num).toInt(),
      additionalOccurrences: (json['additionalOccurrences'] as List<dynamic>?)
              ?.map((e) => DateTime.parse(e as String))
              .toList() ??
          const [],
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      totalDoses: (json['totalDoses'] as num?)?.toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$EveryXHoursImplToJson(_$EveryXHoursImpl instance) =>
    <String, dynamic>{
      'timezoneId': instance.timezoneId,
      'startDate': instance.startDate.toIso8601String(),
      'graceMinutes': instance.graceMinutes,
      'snoozeMinutes': instance.snoozeMinutes,
      'repeatEveryMinutes': instance.repeatEveryMinutes,
      'maxRepeats': instance.maxRepeats,
      'hours': instance.hours,
      'additionalOccurrences': instance.additionalOccurrences
          .map((e) => e.toIso8601String())
          .toList(),
      'endDate': instance.endDate?.toIso8601String(),
      'totalDoses': instance.totalDoses,
      'runtimeType': instance.$type,
    };

_$EveryXDaysImpl _$$EveryXDaysImplFromJson(Map<String, dynamic> json) =>
    _$EveryXDaysImpl(
      timezoneId: json['timezoneId'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      graceMinutes: (json['graceMinutes'] as num).toInt(),
      snoozeMinutes: (json['snoozeMinutes'] as num).toInt(),
      repeatEveryMinutes: (json['repeatEveryMinutes'] as num).toInt(),
      maxRepeats: (json['maxRepeats'] as num).toInt(),
      days: (json['days'] as num).toInt(),
      timesOfDay: (json['timesOfDay'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      additionalOccurrences: (json['additionalOccurrences'] as List<dynamic>?)
              ?.map((e) => DateTime.parse(e as String))
              .toList() ??
          const [],
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      totalDoses: (json['totalDoses'] as num?)?.toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$EveryXDaysImplToJson(_$EveryXDaysImpl instance) =>
    <String, dynamic>{
      'timezoneId': instance.timezoneId,
      'startDate': instance.startDate.toIso8601String(),
      'graceMinutes': instance.graceMinutes,
      'snoozeMinutes': instance.snoozeMinutes,
      'repeatEveryMinutes': instance.repeatEveryMinutes,
      'maxRepeats': instance.maxRepeats,
      'days': instance.days,
      'timesOfDay': instance.timesOfDay,
      'additionalOccurrences': instance.additionalOccurrences
          .map((e) => e.toIso8601String())
          .toList(),
      'endDate': instance.endDate?.toIso8601String(),
      'totalDoses': instance.totalDoses,
      'runtimeType': instance.$type,
    };

_$CyclePatternImpl _$$CyclePatternImplFromJson(Map<String, dynamic> json) =>
    _$CyclePatternImpl(
      timezoneId: json['timezoneId'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      graceMinutes: (json['graceMinutes'] as num).toInt(),
      snoozeMinutes: (json['snoozeMinutes'] as num).toInt(),
      repeatEveryMinutes: (json['repeatEveryMinutes'] as num).toInt(),
      maxRepeats: (json['maxRepeats'] as num).toInt(),
      daysOn: (json['daysOn'] as num).toInt(),
      daysOff: (json['daysOff'] as num).toInt(),
      timesOfDay: (json['timesOfDay'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      additionalOccurrences: (json['additionalOccurrences'] as List<dynamic>?)
              ?.map((e) => DateTime.parse(e as String))
              .toList() ??
          const [],
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      totalDoses: (json['totalDoses'] as num?)?.toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$CyclePatternImplToJson(_$CyclePatternImpl instance) =>
    <String, dynamic>{
      'timezoneId': instance.timezoneId,
      'startDate': instance.startDate.toIso8601String(),
      'graceMinutes': instance.graceMinutes,
      'snoozeMinutes': instance.snoozeMinutes,
      'repeatEveryMinutes': instance.repeatEveryMinutes,
      'maxRepeats': instance.maxRepeats,
      'daysOn': instance.daysOn,
      'daysOff': instance.daysOff,
      'timesOfDay': instance.timesOfDay,
      'additionalOccurrences': instance.additionalOccurrences
          .map((e) => e.toIso8601String())
          .toList(),
      'endDate': instance.endDate?.toIso8601String(),
      'totalDoses': instance.totalDoses,
      'runtimeType': instance.$type,
    };

_$AsNeededImpl _$$AsNeededImplFromJson(Map<String, dynamic> json) =>
    _$AsNeededImpl(
      timezoneId: json['timezoneId'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      graceMinutes: (json['graceMinutes'] as num).toInt(),
      snoozeMinutes: (json['snoozeMinutes'] as num).toInt(),
      repeatEveryMinutes: (json['repeatEveryMinutes'] as num).toInt(),
      maxRepeats: (json['maxRepeats'] as num).toInt(),
      minHoursBetweenDoses: (json['minHoursBetweenDoses'] as num).toInt(),
      additionalOccurrences: (json['additionalOccurrences'] as List<dynamic>?)
              ?.map((e) => DateTime.parse(e as String))
              .toList() ??
          const [],
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      totalDoses: (json['totalDoses'] as num?)?.toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$AsNeededImplToJson(_$AsNeededImpl instance) =>
    <String, dynamic>{
      'timezoneId': instance.timezoneId,
      'startDate': instance.startDate.toIso8601String(),
      'graceMinutes': instance.graceMinutes,
      'snoozeMinutes': instance.snoozeMinutes,
      'repeatEveryMinutes': instance.repeatEveryMinutes,
      'maxRepeats': instance.maxRepeats,
      'minHoursBetweenDoses': instance.minHoursBetweenDoses,
      'additionalOccurrences': instance.additionalOccurrences
          .map((e) => e.toIso8601String())
          .toList(),
      'endDate': instance.endDate?.toIso8601String(),
      'totalDoses': instance.totalDoses,
      'runtimeType': instance.$type,
    };

_$SelectedDatesImpl _$$SelectedDatesImplFromJson(Map<String, dynamic> json) =>
    _$SelectedDatesImpl(
      timezoneId: json['timezoneId'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      graceMinutes: (json['graceMinutes'] as num).toInt(),
      snoozeMinutes: (json['snoozeMinutes'] as num).toInt(),
      repeatEveryMinutes: (json['repeatEveryMinutes'] as num).toInt(),
      maxRepeats: (json['maxRepeats'] as num).toInt(),
      occurrences: (json['occurrences'] as List<dynamic>)
          .map((e) => DateTime.parse(e as String))
          .toList(),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      totalDoses: (json['totalDoses'] as num?)?.toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$SelectedDatesImplToJson(_$SelectedDatesImpl instance) =>
    <String, dynamic>{
      'timezoneId': instance.timezoneId,
      'startDate': instance.startDate.toIso8601String(),
      'graceMinutes': instance.graceMinutes,
      'snoozeMinutes': instance.snoozeMinutes,
      'repeatEveryMinutes': instance.repeatEveryMinutes,
      'maxRepeats': instance.maxRepeats,
      'occurrences':
          instance.occurrences.map((e) => e.toIso8601String()).toList(),
      'endDate': instance.endDate?.toIso8601String(),
      'totalDoses': instance.totalDoses,
      'runtimeType': instance.$type,
    };
