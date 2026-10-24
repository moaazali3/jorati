import 'dart:async';
import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:medication_reminder/app/app.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/app/router.dart';
import 'package:medication_reminder/core/background/health_check_worker.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
        await notificationService.initialize();
        final initialAlarmEventId = await notificationService
            .getInitialAlarmEventId();
        final preferences = await SharedPreferences.getInstance();
        final onboardingComplete =
            preferences.getBool('onboarding_completed') ?? false;
        final initialLocation = initialAlarmEventId != null
            ? '/alarm?eventId=${Uri.encodeQueryComponent(initialAlarmEventId)}'
            : onboardingComplete
            ? '/home'
            : '/onboarding';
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
