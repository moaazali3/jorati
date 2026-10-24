import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';

class ReliabilityStatus {
  const ReliabilityStatus({
    required this.isNotificationEnabled,
    required this.isExactAlarmAllowed,
    required this.isBatteryOptimizationExempt,
    this.isFullScreenIntentAllowed = true,
  });

  final bool isNotificationEnabled;
  final bool isExactAlarmAllowed;
  final bool isBatteryOptimizationExempt;
  final bool isFullScreenIntentAllowed;

  bool get isFullyReliable =>
      isNotificationEnabled &&
      isExactAlarmAllowed &&
      isFullScreenIntentAllowed &&
      isBatteryOptimizationExempt;
}

@singleton
class ReliabilityChecker {
  Future<ReliabilityStatus> checkStatus() async {
    if (kIsWeb || !Platform.isAndroid) {
      return const ReliabilityStatus(
        isNotificationEnabled: true,
        isExactAlarmAllowed: true,
        isBatteryOptimizationExempt: true,
        isFullScreenIntentAllowed: true,
      );
    }

    final notificationStatus = await Permission.notification.status;
    final exactAlarmStatus = await Permission.scheduleExactAlarm.status;
    final batteryOptStatus = await Permission.ignoreBatteryOptimizations.status;
    final fullScreenIntentAllowed = await const MethodChannel(
      'com.example.medication_reminder/alarm_audio',
    ).invokeMethod<bool>('canUseFullScreenIntent');

    return ReliabilityStatus(
      isNotificationEnabled: notificationStatus.isGranted,
      isExactAlarmAllowed: exactAlarmStatus.isGranted,
      isBatteryOptimizationExempt: batteryOptStatus.isGranted,
      isFullScreenIntentAllowed: fullScreenIntentAllowed ?? true,
    );
  }

  Future<void> requestNotificationPermission() async {
    if (!kIsWeb && Platform.isAndroid) {
      await Permission.notification.request();
    }
  }

  Future<void> requestExactAlarmPermission() async {
    if (!kIsWeb && Platform.isAndroid) {
      await Permission.scheduleExactAlarm.request();
    }
  }

  Future<void> requestBatteryOptimizationExemption() async {
    if (!kIsWeb && Platform.isAndroid) {
      await Permission.ignoreBatteryOptimizations.request();
    }
  }

  Future<void> openAppSettingsPage() async {
    if (!kIsWeb && Platform.isAndroid) {
      await openAppSettings();
    }
  }
}
