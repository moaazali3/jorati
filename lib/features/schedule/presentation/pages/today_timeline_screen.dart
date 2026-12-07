import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:medication_reminder/app/design_tokens.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/utils/time_formatter.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/reliability/presentation/widgets/reliability_warning_banner.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';
import 'package:medication_reminder/features/schedule/presentation/bloc/today_schedule_bloc.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class TodayTimelineScreen extends StatefulWidget {
  const TodayTimelineScreen({super.key});

  @override
  State<TodayTimelineScreen> createState() => _TodayTimelineScreenState();
}

class _TodayTimelineScreenState extends State<TodayTimelineScreen> {
  late DateTime _selectedDate;
  late final TodayScheduleBloc _bloc;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _bloc = getIt<TodayScheduleBloc>();
    _loadData();
  }

  void _loadData() {
    _bloc.add(TodayScheduleEvent.loadTodayEvents(_selectedDate));
  }

  Future<void> _openAddMedication() async {
    final result = await context.push<bool>('/medications/add') ?? false;
    if (!mounted) return;
    if (result) {
      _loadData();
    }
  }

  /// Snoozes a dose: the bloc re-schedules its reminder using the
  /// medication's real snooze interval, and a short confirmation is
  /// shown so the user knows when it will ring again.
  void _snoozeDose(
    BuildContext context,
    String eventId,
    int snoozeMinutes,
  ) {
    final l10n = AppLocalizations.of(context)!;
    _bloc.add(
      TodayScheduleEvent.updateStatus(
        eventId: eventId,
        status: EventStatus.snoozed,
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.doseSnoozedConfirmation(snoozeMinutes))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.appointments),
          actions: [
            IconButton(
              tooltip: l10n.today,
              icon: const Icon(Icons.calendar_month_outlined),
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime.now().subtract(const Duration(days: 365)),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (picked != null) {
                  setState(() => _selectedDate = picked);
                  _loadData();
                }
              },
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _openAddMedication,
          tooltip: l10n.addMedication,
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          child: const Icon(Icons.add_rounded),
        ),
        body: Column(
          children: [
            _buildDateBar(l10n),
            Expanded(
              child: BlocBuilder<TodayScheduleBloc, TodayScheduleState>(
                builder: (context, state) {
                  return state.when(
                    initial: () =>
                        const Center(child: CircularProgressIndicator()),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (msg) => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              msg,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 16),
                            FilledButton.tonal(
                              onPressed: _loadData,
                              child: Text(l10n.retry),
                            ),
                          ],
                        ),
                      ),
                    ),
                    loaded: (events, medications, _, _) {
                      final takenCount = events
                          .where((e) => e.status == EventStatus.taken)
                          .length;
                      final totalCount = events.length;
                      final progress = totalCount > 0
                          ? takenCount / totalCount
                          : 0.0;

                      final now = DateTime.now();
                      final pendingEvents = events
                          .where((e) => e.status == EventStatus.pending)
                          .toList();
                      final isPastDate = DateUtils.dateOnly(
                        _selectedDate,
                      ).isBefore(DateUtils.dateOnly(now));
                      DoseEvent? nextEvent;
                      if (!isPastDate) {
                        for (final event in pendingEvents) {
                          if (event.scheduledAt.isAfter(now)) {
                            nextEvent = event;
                            break;
                          }
                        }
                        if (nextEvent == null &&
                            DateUtils.dateOnly(_selectedDate).isAfter(
                              DateUtils.dateOnly(now),
                            ) &&
                            pendingEvents.isNotEmpty) {
                          nextEvent = pendingEvents.first;
                        }
                      }

                      return SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(
                          AppDesignTokens.space16,
                          AppDesignTokens.space16,
                          AppDesignTokens.space16,
                          104,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const ReliabilityWarningBanner(),
                            if (nextEvent != null) ...[
                              AnimatedSwitcher(
                                duration:
                                    (MediaQuery.maybeOf(
                                          context,
                                        )?.disableAnimations ??
                                        false)
                                    ? Duration.zero
                                    : const Duration(milliseconds: 280),
                                switchInCurve: Curves.easeOutCubic,
                                switchOutCurve: Curves.easeInCubic,
                                transitionBuilder: (child, animation) =>
                                    FadeTransition(
                                      opacity: animation,
                                      child: child,
                                    ),
                                child: _buildNextDoseHeroCard(
                                  l10n,
                                  nextEvent,
                                  medications,
                                ),
                              ),
                              const SizedBox(height: AppDesignTokens.space16),
                            ],
                            _buildGreetingAndProgress(
                              l10n,
                              takenCount,
                              totalCount,
                              progress,
                            ),
                            const SizedBox(height: AppDesignTokens.space16),
                            if (events.isEmpty)
                              _buildEmptyState(l10n)
                            else ...[
                              Padding(
                                padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
                                child: Text(
                                  l10n.upcomingDosesHeading,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                              ...List.generate(
                                events.length,
                                (index) => _buildDoseCard(
                                  l10n,
                                  events[index],
                                  medications,
                                  isLast: index == events.length - 1,
                                ),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGreetingAndProgress(
    AppLocalizations l10n,
    int taken,
    int total,
    double progress,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDesignTokens.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.task_alt_rounded, size: 24, color: colors.secondary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.todaySummaryHeading,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Text(
                '$taken / $total',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: colors.secondary,
                  fontWeight: FontWeight.w800,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: progress),
            duration: (MediaQuery.maybeOf(context)?.disableAnimations ?? false)
                ? Duration.zero
                : const Duration(milliseconds: 520),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) => ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 7,
                color: colors.secondary,
                backgroundColor: colors.secondaryContainer,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.doseTakenCount(taken.toString(), total.toString()),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextDoseHeroCard(
    AppLocalizations l10n,
    DoseEvent event,
    Map<String, Medication> medications,
  ) {
    final medication = medications[event.medicationId];
    final state = context.watch<TodayScheduleBloc>().state;
    final schedules = state.maybeWhen(
      loaded: (events, medications, selectedDate, medicationSchedules) =>
          medicationSchedules,
      orElse: () => null,
    );
    final snoozeMinutes =
        schedules?[event.medicationId]?.snoozeMinutes ?? 10;
    final colors = Theme.of(context).colorScheme;
    return Card(
      key: ValueKey(event.id),
      color: colors.primary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadiusDirectional.only(
          topStart: Radius.circular(28),
          topEnd: Radius.circular(28),
          bottomStart: Radius.circular(8),
          bottomEnd: Radius.circular(28),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDesignTokens.space20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.alarm_rounded,
                  color: colors.onPrimary,
                ),
                const SizedBox(width: AppDesignTokens.space8),
                Text(
                  l10n.nextDose,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: colors.onPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              formatWallClock12h(context, event.localWallClock),
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.onPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              medication?.name ?? l10n.medicationUnavailable,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: colors.onPrimary,
              ),
            ),
            if (medication != null) ...[
              const SizedBox(height: 4),
              Text(
                '${medication.doseAmount} ${medication.doseUnit}',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colors.onPrimary,
                ),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () {
                _bloc.add(
                  TodayScheduleEvent.updateStatus(
                    eventId: event.id,
                    status: EventStatus.taken,
                  ),
                );
              },
              icon: const Icon(Icons.check_rounded),
              label: Text(l10n.takeDoseNow),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                backgroundColor: colors.onPrimary,
                foregroundColor: colors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateBar(AppLocalizations l10n) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final locale = Localizations.localeOf(context).toString();
    final df = DateFormat(
      isArabic ? 'EEEE، d MMMM' : 'EEEE, MMM d',
      locale,
    );
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        border: Border(bottom: BorderSide(color: colors.outlineVariant)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          IconButton(
            tooltip: AppLocalizations.of(context)!.previousDay,
            icon: const Icon(Icons.chevron_left_rounded),
            onPressed: () {
              setState(() {
                _selectedDate = _selectedDate.subtract(const Duration(days: 1));
              });
              _loadData();
            },
          ),
          Expanded(
            child: Text(
              df.format(_selectedDate),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          IconButton(
            tooltip: AppLocalizations.of(context)!.nextDay,
            icon: const Icon(Icons.chevron_right_rounded),
            onPressed: () {
              setState(() {
                _selectedDate = _selectedDate.add(const Duration(days: 1));
              });
              _loadData();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.event_available_outlined,
              size: 56,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 20),
            Text(
              l10n.noDosesToday,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _openAddMedication,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addMedication),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoseCard(
    AppLocalizations l10n,
    DoseEvent event,
    Map<String, Medication> medications, {
    required bool isLast,
  }) {
    final medication = medications[event.medicationId];
    final state = context.watch<TodayScheduleBloc>().state;
    final schedules = state.maybeWhen(
      loaded: (events, medications, selectedDate, medicationSchedules) =>
          medicationSchedules,
      orElse: () => null,
    );
    final snoozeMinutes =
        schedules?[event.medicationId]?.snoozeMinutes ?? 10;
    final colors = Theme.of(context).colorScheme;
    Color statusColor;
    IconData statusIcon;
    String statusLabel;

    switch (event.status) {
      case EventStatus.taken:
        statusColor = colors.secondary;
        statusIcon = Icons.check_circle_outline_rounded;
        statusLabel = l10n.taken;
      case EventStatus.skipped:
        statusColor = colors.outline;
        statusIcon = Icons.remove_circle_outline_rounded;
        statusLabel = l10n.skip;
      case EventStatus.missed:
        statusColor = Theme.of(context).colorScheme.error;
        statusIcon = Icons.error_outline_rounded;
        statusLabel = l10n.missed;
      case EventStatus.snoozed:
        statusColor = Theme.of(context).colorScheme.tertiary;
        statusIcon = Icons.snooze_rounded;
        statusLabel = l10n.snooze;
      case EventStatus.pending:
        statusColor = colors.primary;
        statusIcon = Icons.schedule_rounded;
        statusLabel = l10n.pending;
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final time12h = formatWallClock12h(context, event.localWallClock);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainer : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: event.status == EventStatus.pending
              ? colors.primary.withValues(alpha: 0.25)
              : colors.outlineVariant.withValues(alpha: 0.6),
          width: event.status == EventStatus.pending ? 1.4 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Icon, Name & Dose, and 12-Hour Time Chip
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.medication_rounded,
                  color: statusColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medication?.name ?? l10n.medicationUnavailable,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (medication != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        '${medication.doseAmount} ${medication.doseUnit}${medication.strength.isNotEmpty ? ' · ${medication.strength}' : ''}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // 12-Hour Time Chip
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      size: 14,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      time12h,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: colors.onSurface,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Status Chip and Actions. The buttons live in a Wrap so the
          // three actions never overflow on narrow phones — they flow
          // onto a second line instead of clipping.
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(statusIcon, size: 15, color: statusColor),
                    const SizedBox(width: 5),
                    Text(
                      statusLabel,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: statusColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              if (event.status == EventStatus.pending) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.end,
                    children: [
                      // Taken first and largest, then Snooze, then Skip
                      // last and smallest — the destructive action is
                      // never first in reading order.
                      FilledButton.tonalIcon(
                        onPressed: () => _bloc.add(
                          TodayScheduleEvent.updateStatus(
                            eventId: event.id,
                            status: EventStatus.taken,
                          ),
                        ),
                        icon: const Icon(Icons.check_rounded, size: 18),
                        label: Text(
                          l10n.takeDoseNow,
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.onPrimary,
                          ),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.primary,
                          foregroundColor: colors.onPrimary,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          minimumSize: const Size(0, 36),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () =>
                            _snoozeDose(context, event.id, snoozeMinutes),
                        icon: const Icon(Icons.snooze_rounded, size: 16),
                        label: Text(l10n.snoozeMinutes(snoozeMinutes)),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          minimumSize: const Size(0, 36),
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _bloc.add(
                          TodayScheduleEvent.updateStatus(
                            eventId: event.id,
                            status: EventStatus.skipped,
                          ),
                        ),
                        icon: const Icon(Icons.close_rounded, size: 16, color: AppDesignTokens.danger),
                        label: Text(
                          l10n.skip,
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppDesignTokens.danger,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          minimumSize: const Size(0, 36),
                          side: BorderSide(
                            color: AppDesignTokens.danger.withValues(alpha: 0.35),
                          ),
                          backgroundColor: AppDesignTokens.danger.withValues(alpha: isDark ? 0.2 : 0.08),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
