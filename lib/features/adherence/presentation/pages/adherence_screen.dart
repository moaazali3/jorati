import 'dart:async';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:medication_reminder/app/design_tokens.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/adherence/domain/usecases/pdf_report_generator.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';
import 'package:medication_reminder/features/settings/domain/usecases/backup_restore.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class AdherenceScreen extends StatefulWidget {
  const AdherenceScreen({super.key});

  @override
  State<AdherenceScreen> createState() => _AdherenceScreenState();
}

class _AdherenceScreenState extends State<AdherenceScreen> {
  int _periodDays = 7;
  ReportTemplate _selectedTemplate = ReportTemplate.doctorSummary;
  bool _loading = true;
  bool _exporting = false;
  List<Medication> _medications = const [];
  List<DoseEvent> _events = const [];

  @override
  void initState() {
    super.initState();
    unawaited(_loadData());
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    final now = DateTime.now();
    final start = DateUtils.dateOnly(now).subtract(Duration(days: _periodDays - 1));
    final end = DateUtils.dateOnly(now).add(const Duration(days: 1));

    var meds = <Medication>[];
    var events = <DoseEvent>[];

    if (getIt.isRegistered<MedicationRepository>()) {
      final medsRes = await getIt<MedicationRepository>().getMedications();
      meds = medsRes.getOrElse((_) => <Medication>[]);
    }
    if (getIt.isRegistered<DoseEventRepository>()) {
      final eventsRes = await getIt<DoseEventRepository>().getEventsForDateRange(
        start,
        end,
      );
      events = eventsRes.getOrElse((_) => <DoseEvent>[]);
    }

    if (!mounted) return;
    setState(() {
      _medications = meds;
      _events = events;
      _loading = false;
    });
  }

  int get _totalTaken =>
      _events.where((e) => e.status == EventStatus.taken).length;

  int get _totalMissed =>
      _events.where((e) => e.status == EventStatus.missed).length;

  int get _totalSkipped =>
      _events.where((e) => e.status == EventStatus.skipped).length;

  double get _adherenceRate {
    final denom = _totalTaken + _totalMissed + _totalSkipped;
    if (denom == 0) return 0;
    return (_totalTaken / denom) * 100;
  }

  int get _streakDays {
    final today = DateUtils.dateOnly(DateTime.now());
    var streak = 0;
    for (var i = 0; i < _periodDays; i++) {
      final day = today.subtract(Duration(days: i));
      final dayEvents = _events
          .where((e) => DateUtils.isSameDay(e.scheduledAt, day))
          .toList();
      if (dayEvents.isEmpty) {
        if (i == 0) continue;
        break;
      }
      final allGood = dayEvents.every(
        (e) => e.status == EventStatus.taken || e.status == EventStatus.pending,
      );
      final hasTaken = dayEvents.any((e) => e.status == EventStatus.taken);
      if (allGood && hasTaken) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }

  List<double> get _last7DaysTakenCounts {
    final today = DateUtils.dateOnly(DateTime.now());
    return List<double>.generate(7, (index) {
      final day = today.subtract(Duration(days: 6 - index));
      return _events
          .where(
            (e) =>
                e.status == EventStatus.taken &&
                DateUtils.isSameDay(e.scheduledAt, day),
          )
          .length
          .toDouble();
    });
  }

  Future<void> _exportPdf() async {
    final l10n = AppLocalizations.of(context)!;
    final settings = getIt.isRegistered<SettingsCubit>()
        ? getIt<SettingsCubit>().state
        : null;
    final langCode =
        settings?.locale.languageCode ?? Localizations.localeOf(context).languageCode;

    setState(() => _exporting = true);
    try {
      await PdfReportGenerator.generateAndShareReport(
        template: _selectedTemplate,
        adherencePercentage: _adherenceRate,
        totalTaken: _totalTaken,
        totalMissed: _totalMissed,
        totalSkipped: _totalSkipped,
        periodDays: _periodDays,
        medications: _medications,
        events: _events,
        languageCode: langCode,
        patientName: settings?.userName ?? '',
      );
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.reportExportFailed}: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _exportJson() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await BackupRestoreService.exportBackupJson({
        'exportedAt': DateTime.now().toIso8601String(),
        'version': 1,
        'periodDays': _periodDays,
        'data': {
          'medications': _medications
              .map(
                (m) => {
                  'id': m.id,
                  'name': m.name,
                  'strength': m.strength,
                  'form': m.form,
                  'doseAmount': m.doseAmount,
                  'doseUnit': m.doseUnit,
                  'isCritical': m.isCritical,
                  'isActive': m.isActive,
                },
              )
              .toList(),
          'doseEvents': _events
              .map(
                (e) => {
                  'id': e.id,
                  'medicationId': e.medicationId,
                  'scheduledAt': e.scheduledAt.toIso8601String(),
                  'localWallClock': e.localWallClock,
                  'status': e.status.name,
                },
              )
              .toList(),
        },
      });
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.reportExportFailed}: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final weeklyCounts = _last7DaysTakenCounts;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adherenceAndReportsTitle),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Period Selector
                  SegmentedButton<int>(
                    segments: [
                      ButtonSegment<int>(
                        value: 7,
                        label: Text(l10n.reportPeriodLast7Days),
                      ),
                      ButtonSegment<int>(
                        value: 30,
                        label: Text(l10n.reportPeriodLast30Days),
                      ),
                    ],
                    selected: {_periodDays},
                    onSelectionChanged: (selection) {
                      setState(() => _periodDays = selection.first);
                      unawaited(_loadData());
                    },
                  ),
                  const SizedBox(height: 16),

                  // Streak Banner
                  Card(
                    color: colors.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          Icon(
                            Icons.local_fire_department_rounded,
                            size: 44,
                            color: colors.onPrimaryContainer,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.streakDaysTitle(_streakDays),
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: colors.onPrimaryContainer,
                                      ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _streakDays > 0
                                      ? l10n.streakEncouragement
                                      : l10n.streakEmptyEncouragement,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: colors.onPrimaryContainer,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Stats Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          context,
                          title: l10n.adherenceRateLabel,
                          value: '${_adherenceRate.toStringAsFixed(0)}%',
                          color: colors.primary,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildStatCard(
                          context,
                          title: l10n.dosesTaken,
                          value: '$_totalTaken',
                          color: colors.secondary,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildStatCard(
                          context,
                          title: l10n.dosesMissed,
                          value: '$_totalMissed',
                          color: colors.error,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Weekly Overview Chart
                  Text(
                    l10n.weeklyOverviewHeading,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  if (_events.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          l10n.noDataForReportPeriod,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                        ),
                      ),
                    )
                  else
                    SizedBox(
                      height: 180,
                      child: BarChart(
                        BarChartData(
                          borderData: FlBorderData(show: false),
                          titlesData: const FlTitlesData(
                            rightTitles: AxisTitles(),
                            topTitles: AxisTitles(),
                          ),
                          barGroups: List.generate(
                            weeklyCounts.length,
                            (index) => _makeGroupData(
                              index,
                              weeklyCounts[index],
                              weeklyCounts[index] > 0
                                  ? colors.primary
                                  : colors.outlineVariant,
                            ),
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 28),

                  // Report Templates Picker
                  Text(
                    l10n.reportTemplatesHeading,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.reportTemplatesSubtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 12),
                  _TemplateOptionCard(
                    icon: Icons.medical_information_outlined,
                    title: l10n.reportTemplateDoctorTitle,
                    description: l10n.reportTemplateDoctorDesc,
                    selected: _selectedTemplate == ReportTemplate.doctorSummary,
                    onTap: () => setState(
                      () => _selectedTemplate = ReportTemplate.doctorSummary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _TemplateOptionCard(
                    icon: Icons.medication_liquid_outlined,
                    title: l10n.reportTemplateScheduleTitle,
                    description: l10n.reportTemplateScheduleDesc,
                    selected:
                        _selectedTemplate == ReportTemplate.medicationSchedule,
                    onTap: () => setState(
                      () =>
                          _selectedTemplate = ReportTemplate.medicationSchedule,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _TemplateOptionCard(
                    icon: Icons.history_rounded,
                    title: l10n.reportTemplateLogTitle,
                    description: l10n.reportTemplateLogDesc,
                    selected:
                        _selectedTemplate == ReportTemplate.detailedDoseLog,
                    onTap: () => setState(
                      () => _selectedTemplate = ReportTemplate.detailedDoseLog,
                    ),
                  ),
                  const SizedBox(height: 24),

                  FilledButton.icon(
                    onPressed: _exporting ? null : () => unawaited(_exportPdf()),
                    icon: _exporting
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.picture_as_pdf_rounded),
                    label: Text(l10n.exportSelectedPdfReport),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(
                        AppDesignTokens.minTouchTargetSize,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppDesignTokens.pillRadius,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    onPressed: () => unawaited(_exportJson()),
                    icon: const Icon(Icons.download_rounded),
                    label: Text(l10n.exportBackupJsonButton),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(
                        AppDesignTokens.secondaryTouchTargetSize,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppDesignTokens.pillRadius,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: <BarChartRodData>[
        BarChartRodData(
          toY: y,
          color: color,
          width: 16,
          borderRadius: BorderRadius.circular(6),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        child: Column(
          children: [
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TemplateOptionCard extends StatelessWidget {
  const _TemplateOptionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: selected
          ? colors.primaryContainer.withValues(alpha: 0.35)
          : colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(
          color: selected ? colors.primary : colors.outlineVariant,
          width: selected ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                icon,
                size: 28,
                color: selected ? colors.primary : colors.onSurfaceVariant,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: selected ? colors.primary : colors.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
