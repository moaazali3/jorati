// ignore_for_file: unreachable_from_main // Registered via GetIt dependency injection

import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:drift/drift.dart' as drift;
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:injectable/injectable.dart';
import 'package:medication_reminder/core/database/database.dart';
import 'package:medication_reminder/core/database/dose_intake_recorder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

String medicationReminderTitle(String medicationName, String languageCode) {
  return languageCode == 'ar'
      ? 'موعد جرعة: $medicationName'
      : 'Time for $medicationName';
}

Future<String> medicationReminderBody(
  double doseAmount,
  String doseUnit,
  String languageCode,
  DateTime scheduledAt,
) async {
  await initializeDateFormatting(languageCode);
  final time = DateFormat.Hm(languageCode).format(scheduledAt);
  return languageCode == 'ar'
      ? 'الساعة $time · الجرعة $doseAmount $doseUnit'
      : 'At $time · dose $doseAmount $doseUnit';
}

@pragma('vm:entry-point')
Future<void> notificationTapBackground(
  NotificationResponse notificationResponse,
) async {
  final actionId = notificationResponse.actionId;
  final eventId = notificationResponse.payload;
  if (eventId == null ||
      (actionId != 'taken' && actionId != 'snooze' && actionId != 'skip')) {
    return;
  }

  final database = AppDatabase();
  try {
    final now = DateTime.now();
    var snoozeMinutes = 0;
    var notificationId = notificationResponse.id;
    final medication = await database.transaction(() async {
      final eventQuery = database.select(database.doseEventsTable)
        ..where((event) => event.id.equals(eventId));
      final event = await eventQuery.getSingleOrNull();
      if (event == null ||
          event.status == 'taken' ||
          event.status == 'skipped') {
        return null;
      }
      notificationId ??= event.notificationId;

      final medicationQuery = database.select(database.medicationsTable)
        ..where((medication) => medication.id.equals(event.medicationId));
      final medication = await medicationQuery.getSingleOrNull();
      if (medication == null) {
        throw Exception('Medication not found for dose event $eventId');
      }

      if (actionId == 'snooze') {
        final scheduleQuery = database.select(database.doseSchedulesTable)
          ..where(
            (schedule) => schedule.medicationId.equals(event.medicationId),
          );
        final schedule = await scheduleQuery.getSingleOrNull();
        if (schedule == null) {
          throw Exception('Schedule not found for dose event $eventId');
        }
        snoozeMinutes = schedule.snoozeMinutes > 0
            ? schedule.snoozeMinutes
            : 10;
      }

      await (database.update(
        database.doseEventsTable,
      )..where((doseEvent) => doseEvent.id.equals(eventId))).write(
        DoseEventsTableCompanion(
          status: drift.Value(
            actionId == 'taken'
                ? 'taken'
                : actionId == 'skip'
                ? 'skipped'
                : 'snoozed',
          ),
          resolvedAt: drift.Value(now),
          resolvedBy: const drift.Value('notification'),
        ),
      );

      if (actionId == 'taken') {
        await recordDoseIntake(
          database,
          eventId: eventId,
          medicationId: event.medicationId,
          doseAmount: medication.doseAmount,
          takenAt: now,
          source: 'notification',
        );
      }
      return medication;
    });

    if (medication == null) return;
    final preferences = await SharedPreferences.getInstance();
    final languageCode = preferences.getString('app_language_code') ?? 'en';

    final resolvedNotificationId = notificationId;
    if (resolvedNotificationId == null) {
      throw Exception('Notification ID is missing for dose event $eventId');
    }

    final notificationService = NotificationService();
    await notificationService.cancelNotification(resolvedNotificationId);
    if (actionId == 'snooze') {
      await notificationService.scheduleDoseNotification(
        id: resolvedNotificationId,
        title: medicationReminderTitle(medication.name, languageCode),
        body: await medicationReminderBody(
          medication.doseAmount,
          medication.doseUnit,
          languageCode,
          now.add(Duration(minutes: snoozeMinutes)),
        ),
        scheduledDate: now.add(Duration(minutes: snoozeMinutes)),
        channelId: medication.isCritical
            ? 'meds_critical_v1'
            : 'meds_normal_v1',
        payload: eventId,
        snoozeMinutes: snoozeMinutes,
      );
    }
  } on Exception catch (error, stackTrace) {
    log(
      'Failed to process notification action: $error',
      stackTrace: stackTrace,
    );
    rethrow;
  } finally {
    await database.close();
  }
}

@singleton
class NotificationService {
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;
  String _languageCode = 'en';
  void Function(String eventId)? _onOpenDose;
  String? _pendingDoseToOpen;

  void setAlarmRouteHandler(void Function(String eventId) handler) {
    _onOpenDose = handler;
    final pendingDose = _pendingDoseToOpen;
    if (pendingDose != null) {
      _pendingDoseToOpen = null;
      handler(pendingDose);
    }
  }

  Future<String?> getInitialAlarmEventId() async {
    // Local notification launch details are only available on mobile, where
    // the plugin is initialized above. Desktop builds deliberately skip plugin
    // initialization and must continue through the normal app startup route.
    if (kIsWeb || (!Platform.isAndroid && !Platform.isIOS)) return null;

    if (!_initialized) await initialize();
    final launchDetails = await _flutterLocalNotificationsPlugin
        .getNotificationAppLaunchDetails();
    final response = launchDetails?.notificationResponse;
    if (launchDetails?.didNotificationLaunchApp == true &&
        response?.actionId == null) {
      return response?.payload;
    }
    return null;
  }

  void _handleNotificationResponse(NotificationResponse response) {
    final eventId = response.payload;
    if (response.actionId == null && eventId != null) {
      final handler = _onOpenDose;
      if (handler == null) {
        _pendingDoseToOpen = eventId;
      } else {
        handler(eventId);
      }
      return;
    }
    if (response.actionId != null) {
      unawaited(notificationTapBackground(response));
    }
  }

  Future<void> initialize() async {
    if (_initialized) return;

    final preferences = await SharedPreferences.getInstance();
    _languageCode = preferences.getString('app_language_code') ?? 'en';
    tz.initializeTimeZones();

    if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
      try {
        final timeZoneName =
            (await FlutterTimezone.getLocalTimezone()).identifier;
        tz.setLocalLocation(tz.getLocation(timeZoneName));
      } on Exception catch (e) {
        log('Failed to get local timezone: $e');
      }

      const initializationSettingsAndroid = AndroidInitializationSettings(
        'ic_stat_pill',
      );

      const initializationSettingsDarwin = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );

      const initializationSettings = InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsDarwin,
      );

      await _flutterLocalNotificationsPlugin.initialize(
        settings: initializationSettings,
        onDidReceiveNotificationResponse: _handleNotificationResponse,
        onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
      );

      await _createChannels();
    }

    _initialized = true;
  }

  Future<void> _createChannels() async {
    final androidImplementation = _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    if (androidImplementation != null) {
      await androidImplementation.createNotificationChannel(
        const AndroidNotificationChannel(
          'meds_critical_v1',
          'Critical Medications',
          description: 'High priority medication reminders',
          importance: Importance.max,
        ),
      );
      await androidImplementation.createNotificationChannel(
        const AndroidNotificationChannel(
          'meds_normal_v1',
          'Normal Medications',
          description: 'Standard medication reminders',
          importance: Importance.high,
        ),
      );
      await androidImplementation.createNotificationChannel(
        const AndroidNotificationChannel(
          'meds_low_stock_v1',
          'Low Stock Alerts',
          description: 'Reminders for low stock medications',
        ),
      );
      await androidImplementation.createNotificationChannel(
        const AndroidNotificationChannel(
          'meds_missed_v1',
          'Missed Medications',
          description: 'Alerts for missed medications',
          importance: Importance.high,
        ),
      );
      await androidImplementation.createNotificationChannel(
        const AndroidNotificationChannel(
          'sync_alerts_v1',
          'Sync Alerts',
          description: 'Synchronization status alerts',
          importance: Importance.low,
        ),
      );
    }
  }

  Future<bool> requestPermissions() async {
    if (kIsWeb || (!Platform.isAndroid && !Platform.isIOS)) {
      return true;
    }

    final androidImplementation = _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    var granted = false;
    if (androidImplementation != null) {
      granted =
          await androidImplementation.requestNotificationsPermission() ?? false;
      await androidImplementation.requestExactAlarmsPermission();
      await androidImplementation.requestFullScreenIntentPermission();
    } else {
      final iosImplementation = _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      if (iosImplementation != null) {
        granted =
            await iosImplementation.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            false;
      }
    }
    return granted;
  }

  Future<bool> requestFullScreenIntentPermission() async {
    if (kIsWeb || !Platform.isAndroid) return true;
    final androidImplementation = _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    return await androidImplementation?.requestFullScreenIntentPermission() ??
        false;
  }

  Future<void> scheduleDoseNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    required String channelId,
    String? payload,
    int? snoozeMinutes,
  }) async {
    await initialize();

    if (kIsWeb || (!Platform.isAndroid && !Platform.isIOS)) {
      log('Notification scheduling skipped on non-mobile platform');
      return;
    }
    final preferences = await SharedPreferences.getInstance();
    _languageCode = preferences.getString('app_language_code') ?? 'en';
    final alarmSoundUri = preferences.getString('alarm_sound_uri');

    final location = tz.local;
    final scheduledTzDate = tz.TZDateTime.from(scheduledDate, location);

    if (scheduledTzDate.isBefore(tz.TZDateTime.now(location))) {
      return;
    }

    // The snooze action must show the medication's real snooze
    // interval (10 minutes today); a hardcoded "15 min" would lie.
    final snoozeLabelMinutes = snoozeMinutes ?? 10;

    var notificationChannelId = channelId;
    if (alarmSoundUri != null && Platform.isAndroid) {
      final suffix = _stableSoundChannelSuffix(alarmSoundUri);
      notificationChannelId = '${channelId}_$suffix';
      final androidImplementation = _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      await androidImplementation?.createNotificationChannel(
        AndroidNotificationChannel(
          notificationChannelId,
          _getChannelName(channelId, _languageCode),
          description: _getChannelDescription(channelId, _languageCode),
          importance: channelId == 'meds_critical_v1'
              ? Importance.max
              : Importance.high,
          sound: UriAndroidNotificationSound(alarmSoundUri),
          audioAttributesUsage: AudioAttributesUsage.alarm,
        ),
      );
    }

    final androidDetails = AndroidNotificationDetails(
      notificationChannelId,
      _getChannelName(channelId, _languageCode),
      channelDescription: _getChannelDescription(channelId, _languageCode),
      importance: Importance.max,
      priority: Priority.high,
      fullScreenIntent: true,
      actions: <AndroidNotificationAction>[
        AndroidNotificationAction(
          'taken',
          _languageCode == 'ar' ? 'أخذت الجرعة' : 'I took it',
        ),
        AndroidNotificationAction(
          'snooze',
          _languageCode == 'ar'
              ? 'تأجيل $snoozeLabelMinutes دقيقة'
              : 'Snooze $snoozeLabelMinutes min',
        ),
        AndroidNotificationAction(
          'skip',
          _languageCode == 'ar' ? 'تخطي' : 'Skip',
        ),
      ],
    );

    const iosDetails = DarwinNotificationDetails();

    final notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _flutterLocalNotificationsPlugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledTzDate,
      notificationDetails: notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: payload,
    );
  }

  String _stableSoundChannelSuffix(String uri) {
    var hash = 0x811c9dc5;
    for (final codeUnit in uri.codeUnits) {
      hash = ((hash ^ codeUnit) * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16);
  }

  Future<void> cancelNotification(int id) async {
    if (kIsWeb || (!Platform.isAndroid && !Platform.isIOS)) return;
    await _flutterLocalNotificationsPlugin.cancel(id: id);
  }

  Future<List<PendingNotificationRequest>>
  getPendingNotificationRequests() async {
    if (kIsWeb || (!Platform.isAndroid && !Platform.isIOS)) {
      return <PendingNotificationRequest>[];
    }
    return _flutterLocalNotificationsPlugin.pendingNotificationRequests();
  }

  String _getChannelName(String channelId, String languageCode) {
    if (languageCode == 'ar') {
      switch (channelId) {
        case 'meds_critical_v1':
          return 'أدوية مهمة';
        case 'meds_normal_v1':
          return 'تذكيرات الأدوية';
        case 'meds_low_stock_v1':
          return 'نقص مخزون الدواء';
        case 'meds_missed_v1':
          return 'جرعات فائتة';
        case 'sync_alerts_v1':
          return 'حالة المزامنة';
        default:
          return 'إشعارات عامة';
      }
    }
    switch (channelId) {
      case 'meds_critical_v1':
        return 'Critical Medications';
      case 'meds_normal_v1':
        return 'Normal Medications';
      case 'meds_low_stock_v1':
        return 'Low Stock Alerts';
      case 'meds_missed_v1':
        return 'Missed Medications';
      case 'sync_alerts_v1':
        return 'Sync Alerts';
      default:
        return 'General';
    }
  }

  String _getChannelDescription(String channelId, String languageCode) {
    if (languageCode == 'ar') {
      switch (channelId) {
        case 'meds_critical_v1':
          return 'تنبيهات عالية الأولوية للأدوية المهمة';
        case 'meds_normal_v1':
          return 'تذكيرات مواعيد الأدوية';
        case 'meds_low_stock_v1':
          return 'تنبيهات انخفاض مخزون الدواء';
        case 'meds_missed_v1':
          return 'تنبيهات الجرعات الفائتة';
        case 'sync_alerts_v1':
          return 'تنبيهات حالة المزامنة';
        default:
          return 'إشعارات التطبيق';
      }
    }
    switch (channelId) {
      case 'meds_critical_v1':
        return 'High priority medication reminders';
      case 'meds_normal_v1':
        return 'Standard medication reminders';
      case 'meds_low_stock_v1':
        return 'Reminders for low stock medications';
      case 'meds_missed_v1':
        return 'Alerts for missed medications';
      case 'sync_alerts_v1':
        return 'Synchronization status alerts';
      default:
        return 'General notifications';
    }
  }
}
