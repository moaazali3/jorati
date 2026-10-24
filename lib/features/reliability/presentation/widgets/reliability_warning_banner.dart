import 'dart:async';

import 'package:flutter/material.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/permissions/reliability_checker.dart';
import 'package:medication_reminder/features/reliability/presentation/pages/reliability_checklist_screen.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class ReliabilityWarningBanner extends StatefulWidget {
  const ReliabilityWarningBanner({super.key});

  @override
  State<ReliabilityWarningBanner> createState() =>
      _ReliabilityWarningBannerState();
}

class _ReliabilityWarningBannerState extends State<ReliabilityWarningBanner> {
  ReliabilityStatus? _status;

  @override
  void initState() {
    super.initState();
    unawaited(_check());
  }

  Future<void> _check() async {
    final checker = getIt<ReliabilityChecker>();
    final status = await checker.checkStatus();
    if (mounted) {
      setState(() => _status = status);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_status == null || _status!.isFullyReliable) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final message = !_status!.isNotificationEnabled
        ? l10n.notificationsNeedAttention
        : !_status!.isExactAlarmAllowed
        ? l10n.exactAlarmsNeedAttention
        : l10n.batteryOptimizationNeedAttention;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.tertiaryContainer,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: colors.onTertiaryContainer,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.remindersDelayed,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: colors.onTertiaryContainer,
                  ),
                ),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 14,
                    color: colors.onTertiaryContainer,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              unawaited(
                Navigator.of(context)
                    .push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ReliabilityChecklistScreen(),
                      ),
                    )
                    .then((_) => _check()),
              );
            },
            child: Text(
              l10n.fix,
              style: TextStyle(color: colors.onTertiaryContainer),
            ),
          ),
        ],
      ),
    );
  }
}
