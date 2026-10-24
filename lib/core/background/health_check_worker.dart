// ignore_for_file: unreachable_from_main // Background worker entry point

import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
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
