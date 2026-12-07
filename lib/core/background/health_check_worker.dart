// ignore_for_file: unreachable_from_main // Background worker entry point

import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart';
import 'package:workmanager/workmanager.dart';

const String healthCheckTask = 'com.example.medication_reminder.healthCheck';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    log('Workmanager executeTask: $task');
    if (task == healthCheckTask) {
      WidgetsFlutterBinding.ensureInitialized();
      configureDependencies();
      await getIt<NotificationService>().initialize();
      await getIt<ReminderPlanner>().plan(DateTime.now());
      log('Refreshed upcoming medication reminders in background');
      // Doses whose time passed without any action are now missed, so
      // adherence stats and caregiver alerts reflect reality instead
      // of leaving them pending forever.
      final missedResult = await getIt<DoseEventRepository>()
          .markOverdueEventsMissed();
      await missedResult.fold(
        (failure) async => log(
          'Failed to mark overdue doses as missed: ${failure.message}',
        ),
        (missed) async {
          final notifications = getIt<NotificationService>();
          for (final event in missed) {
            final notificationId = event.notificationId;
            if (notificationId != null) {
              await notifications.cancelNotification(notificationId);
            }
          }
          if (missed.isNotEmpty) {
            log('Marked ${missed.length} overdue dose(s) as missed');
          }
        },
      );
    }
    return Future.value(true);
  });
}

class HealthCheckWorker {
  static Future<void> initialize() async {
    if (kIsWeb || !Platform.isAndroid) {
      log('Workmanager initialization skipped on non-Android platform');
      return;
    }
    await Workmanager().initialize(
      callbackDispatcher,
    );
  }

  static Future<void> registerPeriodicHealthCheck() async {
    if (kIsWeb || !Platform.isAndroid) return;
    await Workmanager().registerPeriodicTask(
      'daily_health_check_id',
      healthCheckTask,
      frequency: const Duration(hours: 12),
      constraints: Constraints(
        requiresBatteryNotLow: false,
        requiresCharging: false,
        requiresDeviceIdle: false,
      ),
    );
  }
}
