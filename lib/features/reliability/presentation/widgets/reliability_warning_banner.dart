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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final message = !_status!.isNotificationEnabled
        ? l10n.notificationsNeedAttention
        : !_status!.isExactAlarmAllowed
        ? l10n.exactAlarmsNeedAttention
        : l10n.batteryOptimizationNeedAttention;

    final bgColor = isDark
        ? const Color(0xFF450A0A).withValues(alpha: 0.6)
        : const Color(0xFFFEF2F2);
    final borderColor = isDark
        ? const Color(0xFF7F1D1D)
        : const Color(0xFFFECACA);
    final textColor = isDark
        ? const Color(0xFFFCA5A5)
        : const Color(0xFFB91C1C);
    final titleColor = isDark
        ? const Color(0xFFFEE2E2)
        : const Color(0xFF991B1B);
    final iconColor = isDark
        ? const Color(0xFFF87171)
        : const Color(0xFFDC2626);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: iconColor.withValues(alpha: isDark ? 0.2 : 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.warning_amber_rounded,
              color: iconColor,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.remindersDelayed,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: textColor,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton.tonal(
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
            style: FilledButton.styleFrom(
              backgroundColor: iconColor.withValues(alpha: 0.18),
              foregroundColor: iconColor,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              minimumSize: const Size(60, 36),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(color: borderColor),
              ),
            ),
            child: Text(
              l10n.fix,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
