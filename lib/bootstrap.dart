import 'dart:async';
import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:medication_reminder/app/app.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/app/router.dart';
import 'package:medication_reminder/core/background/health_check_worker.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';

void bootstrap() {
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };

  unawaited(
    runZonedGuarded(
      () async {
        WidgetsFlutterBinding.ensureInitialized();
        configureDependencies();

        final notificationService = getIt<NotificationService>();
        try {
          await notificationService.initialize();
        } on Object catch (error, stackTrace) {
          log(
            'Failed to initialize notifications during startup: $error',
            stackTrace: stackTrace,
          );
        }

        final settingsCubit = getIt<SettingsCubit>();
        try {
          await settingsCubit.loadSettings();
        } on Object catch (error, stackTrace) {
          log(
            'Failed to load settings during startup: $error',
            stackTrace: stackTrace,
          );
        }

        String? initialAlarmEventId;
        try {
          initialAlarmEventId = await notificationService
              .getInitialAlarmEventId();
        } on Object catch (error, stackTrace) {
          log(
            'Failed to inspect initial alarm launch details: $error',
            stackTrace: stackTrace,
          );
        }

        final initialLocation = initialAlarmEventId != null
            ? '/alarm?eventId=${Uri.encodeQueryComponent(initialAlarmEventId)}'
            : '/splash';
        prepareRouter(initialLocation);
        notificationService.setAlarmRouteHandler(openAlarmRoute);
        runApp(const App());
        unawaited(_runStartupMaintenance());
      },
      (error, stackTrace) => log(error.toString(), stackTrace: stackTrace),
    ),
  );
}

Future<void> _runStartupMaintenance() async {
  try {
    await getIt<ReminderPlanner>().plan(DateTime.now());
  } catch (error, stackTrace) {
    log(
      'Failed to refresh scheduled medication reminders: $error',
      stackTrace: stackTrace,
    );
  }

  // Doses whose time passed without any action are now missed, so
  // adherence stats and caregiver alerts reflect reality instead of
  // leaving them pending forever.
  try {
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
  } catch (error, stackTrace) {
    log(
      'Failed to mark overdue doses as missed: $error',
      stackTrace: stackTrace,
    );
  }

  try {
    await HealthCheckWorker.initialize();
    await HealthCheckWorker.registerPeriodicHealthCheck();
  } catch (error, stackTrace) {
    log(
      'Failed to initialize background reminder checks: $error',
      stackTrace: stackTrace,
    );
  }
}
