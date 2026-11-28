import 'dart:async';
import 'package:flutter/material.dart';
import 'package:medication_reminder/app/design_tokens.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/sync/data/datasources/remote_data_source.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';

class PatientCareDashboardScreen extends StatefulWidget {
  const PatientCareDashboardScreen({
    required this.patientId,
    required this.patientName,
    this.isPreview = false,
    super.key,
  });

  final String patientId;
  final String patientName;

  /// When true the screen renders sample data locally instead of calling the
  /// caregiver dashboard endpoint (which only accepts real linked patient ids).
  final bool isPreview;

  @override
  State<PatientCareDashboardScreen> createState() =>
      _PatientCareDashboardScreenState();
}

class _PatientCareDashboardScreenState
    extends State<PatientCareDashboardScreen> {
  bool _loading = true;
  String? _errorMessage;
  Map<String, dynamic>? _dashboardData;
  bool _actionInProgress = false;

  @override
  void initState() {
    super.initState();
    unawaited(_loadDashboard());
  }

  RemoteDataSource _dataSource() {
    if (widget.isPreview) return FakeRemoteDataSource();
    return getIt.isRegistered<RemoteDataSource>()
        ? getIt<RemoteDataSource>()
        : FakeRemoteDataSource();
  }

  Future<void> _loadDashboard() async {
    setState(() {
      _loading = true;
      _errorMessage = null;
    });

    try {
      final data = await _dataSource().getPatientDashboard(widget.patientId);
      if (mounted) {
        setState(() {
          _dashboardData = data;
          _loading = false;
        });
      }
    } on Exception catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString().replaceFirst('Exception: ', '');
          _loading = false;
        });
      }
    }
  }

  Future<void> _confirmMarkTaken(String doseId, String medicationName) async {
    final noteController = TextEditingController();
    final shouldProceed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تأكيد إعطاء الجرعة'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('هل تأكدت من أخذ جرعة $medicationName للمريض بنفسك؟'),
            const SizedBox(height: 12),
            TextField(
              controller: noteController,
              decoration: const InputDecoration(
                labelText: 'ملاحظة (اختياري)',
                hintText: 'مثال: أخذها بعد وجبة الإفطار',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('تأكيد الأخذ الآن'),
          ),
        ],
      ),
    );

    if (shouldProceed != true) return;

    setState(() => _actionInProgress = true);
    try {
      await _dataSource().markPatientDoseTaken(
        patientId: widget.patientId,
        doseId: doseId,
        note: noteController.text.trim().isEmpty ? null : noteController.text.trim(),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('تم تسجيل جرعة $medicationName كـ مأخوذة بنجاح!'),
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        );
        await _loadDashboard();
      }
    } on Exception catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('فشل تسجيل الجرعة: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _actionInProgress = false);
    }
  }

  void _shareCheckInMessage(String medicationName, String time) {
    final message =
        'السلام عليكم يا ${widget.patientName}، بطمن عليك يا غالي، هل أخذت جرعة دواء $medicationName المقررة الساعة $time؟ طمني وربنا يحفظك ويعافيك يا رب ❤️';
    unawaited(Share.share(message, subject: 'تذكير واطمئنان على الدواء'));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.patientName,
          style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            tooltip: l10n.retry,
            onPressed: _loading ? null : _loadDashboard,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _buildBody(theme, colors, l10n),
    );
  }

  Widget _buildBody(ThemeData theme, ColorScheme colors, AppLocalizations l10n) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_rounded, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'تعذر تحميل بيانات المريض',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _loadDashboard,
                icon: const Icon(Icons.refresh),
                label: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
      );
    }

    if (_dashboardData == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person_off_outlined, size: 48, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                'لا توجد بيانات لهذا المريض',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'تأكد من أن المريض ربط حسابه بك عبر رمز الدعوة، ثم أعد المحاولة.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _loadDashboard,
                icon: const Icon(Icons.refresh),
                label: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
      );
    }

    final data = _dashboardData ?? {};
    final hasCriticalAlert = data['hasCriticalAlert'] as bool? ?? false;
    final totalDoses = data['totalDosesToday'] as int? ?? 0;
    final takenDoses = data['takenDosesCount'] as int? ?? 0;
    final missedDoses = data['missedDosesCount'] as int? ?? 0;
    final pendingDoses = data['pendingDosesCount'] as int? ?? 0;
    final rawDoses = data['doses'] as List<dynamic>? ?? [];
    final doses = rawDoses.cast<Map<String, dynamic>>();

    return RefreshIndicator(
      onRefresh: _loadDashboard,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (widget.isPreview) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: colors.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.visibility_outlined, color: colors.onSecondaryContainer),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'وضع المعاينة: هذه بيانات تجريبية لتوضيح شكل لوحة المتابعة، وليست بيانات مريض حقيقي.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSecondaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Peace of Mind Hero Card
          _buildPeaceOfMindCard(hasCriticalAlert, takenDoses, totalDoses),

          const SizedBox(height: 16),

          // Daily Statistics Row
          _buildStatsRow(totalDoses, takenDoses, missedDoses, pendingDoses),

          const SizedBox(height: 24),

          // Header for today's timeline
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.today,
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.primaryContainer.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${doses.length}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          if (doses.isEmpty)
            Card(
              elevation: 0,
              color: colors.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: colors.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: Text(
                    l10n.noDosesToday,
                    style: theme.textTheme.bodyMedium?.copyWith(color: colors.outline),
                  ),
                ),
              ),
            )
          else
            ...doses.map((dose) => _buildDoseItemCard(dose, theme, colors, l10n)),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildPeaceOfMindCard(
    bool hasCriticalAlert,
    int takenCount,
    int totalCount,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (hasCriticalAlert) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppDesignTokens.danger.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppDesignTokens.danger.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: AppDesignTokens.danger,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'تنبيه حرج يحتاج متابعتك!',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: AppDesignTokens.dangerOverdue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'هناك جرعة دواء هامة تم إغلاق منبهها أو لم تؤخذ في موعدها. يرجى التواصل مع المريض للاطمئنان.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppDesignTokens.dangerOverdue,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final isAllTaken = totalCount > 0 && takenCount == totalCount;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppDesignTokens.success.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppDesignTokens.success.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: AppDesignTokens.success,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isAllTaken ? Icons.verified_rounded : Icons.health_and_safety_outlined,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isAllTaken ? 'ممتاز! كل جرعات اليوم أُخذت' : 'المريض في حالة متابعة منتظمة',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isAllTaken
                      ? 'تم تناول جميع أدوية اليوم بنجاح وراحة بال تامة.'
                      : 'تم الالتزام بـ $takenCount من $totalCount جرعات حتى الآن.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(int total, int taken, int missed, int pending) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(child: _buildStatBadge(l10n.filterAll, '$total', colors.outline)),
        const SizedBox(width: 8),
        Expanded(child: _buildStatBadge(l10n.dosesTaken, '$taken', AppDesignTokens.success)),
        const SizedBox(width: 8),
        Expanded(child: _buildStatBadge(l10n.dosesMissed, '$missed', AppDesignTokens.danger)),
        const SizedBox(width: 8),
        Expanded(child: _buildStatBadge(l10n.dosesPending, '$pending', AppDesignTokens.warning)),
      ],
    );
  }

  Widget _buildStatBadge(String label, String count, Color color) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        children: [
          Text(
            count,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }

  Widget _buildDoseItemCard(
    Map<String, dynamic> dose,
    ThemeData theme,
    ColorScheme colors,
    AppLocalizations l10n,
  ) {
    final doseId = dose['doseId']?.toString() ?? '';
    final medName = dose['medicationName']?.toString() ?? 'دواء';
    final strength = dose['strength']?.toString() ?? '';
    final unit = dose['doseUnit']?.toString() ?? '';
    final amount = dose['doseAmount']?.toString() ?? '1';
    final isCritical = dose['isCritical'] as bool? ?? false;
    final time = dose['localWallClock']?.toString() ?? '';
    final status = dose['status']?.toString() ?? 'Pending';
    final narrative = dose['narrative']?.toString() ?? '';

    Color statusColor;
    IconData statusIcon;

    switch (status) {
      case 'Taken':
        statusColor = AppDesignTokens.success;
        statusIcon = Icons.check_circle_rounded;
        break;
      case 'Snoozed':
        statusColor = AppDesignTokens.warning;
        statusIcon = Icons.snooze_rounded;
        break;
      case 'Skipped':
      case 'Missed':
        statusColor = AppDesignTokens.danger;
        statusIcon = Icons.cancel_rounded;
        break;
      default:
        statusColor = colors.outline;
        statusIcon = Icons.schedule_rounded;
        break;
    }

    final isResolved = status == 'Taken';

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isCritical && !isResolved
              ? AppDesignTokens.danger
              : colors.outlineVariant,
          width: isCritical && !isResolved ? 1.5 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(statusIcon, color: statusColor, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              medName,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            time,
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$amount $unit • $strength',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Narrative bar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  if (isCritical)
                    Container(
                      margin: const EdgeInsets.only(left: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppDesignTokens.danger,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'دواء حرج',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  Expanded(
                    child: Text(
                      narrative,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Quick Actions Bar (if not taken)
            if (!isResolved) ...[
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: () => _shareCheckInMessage(medName, time),
                    icon: const Icon(Icons.chat_outlined, size: 16),
                    label: Text(
                      l10n.reassureWhatsApp,
                      style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: _actionInProgress
                        ? null
                        : () => _confirmMarkTaken(doseId, medName),
                    icon: const Icon(Icons.check, size: 16),
                    label: Text(
                      l10n.caregiverAdministeredDose,
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colors.onPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
