import 'dart:async';

import 'package:flutter/material.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/core/permissions/reliability_checker.dart';
import 'package:medication_reminder/features/reliability/presentation/pages/oem_guides_screen.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class ReliabilityChecklistScreen extends StatefulWidget {
  const ReliabilityChecklistScreen({super.key});

  @override
  State<ReliabilityChecklistScreen> createState() =>
      _ReliabilityChecklistScreenState();
}

class _ReliabilityChecklistScreenState
    extends State<ReliabilityChecklistScreen> {
  late final ReliabilityChecker _checker;
  ReliabilityStatus? _status;
  bool _loading = true;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _checker = getIt<ReliabilityChecker>();
    unawaited(_refreshStatus());
  }

  Future<void> _refreshStatus() async {
    if (!mounted) return;
    setState(() {
      _loading = true;
      _loadFailed = false;
    });
    try {
      final status = await _checker.checkStatus();
      if (mounted) {
        setState(() {
          _status = status;
          _loading = false;
        });
      }
    } on Exception {
      if (mounted) {
        setState(() {
          _loadFailed = true;
          _loading = false;
        });
      }
    }
  }

  Future<void> _testAlarm() async {
    final l10n = AppLocalizations.of(context)!;
    final notificationService = getIt<NotificationService>();
    final testTime = DateTime.now().add(const Duration(seconds: 10));

    await notificationService.scheduleDoseNotification(
      id: 999999,
      title: l10n.testReminderTitle,
      body: l10n.testReminderBody,
      scheduledDate: testTime,
      channelId: 'meds_critical_v1',
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.testAlarmScheduled)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.reliabilityChecklist),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => unawaited(_refreshStatus()),
            tooltip: l10n.refreshStatus,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _loadFailed
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.reliabilityCheckFailed,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.tonal(
                      onPressed: () => unawaited(_refreshStatus()),
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildOverallStatusHeader(),
                  const SizedBox(height: 24),
                  _buildCheckItem(
                    title: l10n.notificationsAllowed,
                    subtitle: l10n.notificationsPermissionDescription,
                    isOk: _status?.isNotificationEnabled ?? false,
                    onFix: () async {
                      await _checker.requestNotificationPermission();
                      await _refreshStatus();
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildCheckItem(
                    title: l10n.exactAlarmsAllowed,
                    subtitle: l10n.exactAlarmsPermissionDescription,
                    isOk: _status?.isExactAlarmAllowed ?? false,
                    onFix: () async {
                      await _checker.requestExactAlarmPermission();
                      await _refreshStatus();
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildCheckItem(
                    title: l10n.fullScreenAlarmsAllowed,
                    subtitle: l10n.fullScreenAlarmsDescription,
                    isOk: _status?.isFullScreenIntentAllowed ?? false,
                    onFix: () async {
                      await getIt<NotificationService>()
                          .requestFullScreenIntentPermission();
                      await _refreshStatus();
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildCheckItem(
                    title: l10n.backgroundActivityAllowed,
                    subtitle: l10n.backgroundActivityDescription,
                    isOk: _status?.isBatteryOptimizationExempt ?? false,
                    onFix: () async {
                      await _checker.requestBatteryOptimizationExemption();
                      await _refreshStatus();
                    },
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: _testAlarm,
                    icon: const Icon(Icons.alarm_add),
                    label: Text(l10n.testAlarm),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () {
                      unawaited(
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const OemGuidesScreen(),
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.help_outline),
                    label: Text(l10n.backgroundSettingsGuide),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildOverallStatusHeader() {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isReliable = _status?.isFullyReliable ?? false;
    final color = isReliable ? colors.secondary : colors.onTertiaryContainer;
    final icon = isReliable ? Icons.check_circle : Icons.warning_amber_rounded;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isReliable
            ? colors.secondaryContainer
            : colors.tertiaryContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 36),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isReliable
                      ? l10n.appFullyReliable
                      : l10n.reliabilityActionRequired,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isReliable
                      ? l10n.allPermissionsConfigured
                      : l10n.permissionsMissing,
                  style: TextStyle(color: colors.onSurface),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckItem({
    required String title,
    required String subtitle,
    required bool isOk,
    required VoidCallback onFix,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        leading: Icon(
          isOk ? Icons.check_circle : Icons.error_outline,
          color: isOk ? colors.secondary : colors.error,
          size: 32,
        ),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(subtitle),
        trailing: isOk
            ? Text(
                l10n.ok,
                style: TextStyle(
                  color: colors.secondary,
                  fontWeight: FontWeight.bold,
                ),
              )
            : FilledButton.tonal(
                onPressed: onFix,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(72, 48),
                ),
                child: Text(l10n.fix),
              ),
      ),
    );
  }
}
