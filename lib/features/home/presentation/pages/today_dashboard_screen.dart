import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';
import 'package:medication_reminder/features/schedule/presentation/bloc/today_schedule_bloc.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class TodayDashboardScreen extends StatefulWidget {
  const TodayDashboardScreen({super.key});

  @override
  State<TodayDashboardScreen> createState() => _TodayDashboardScreenState();
}

class _TodayDashboardScreenState extends State<TodayDashboardScreen> {
  late final TodayScheduleBloc _bloc;
  late Future<_DashboardInventoryResult> _inventoryFuture;

  @override
  void initState() {
    super.initState();
    _bloc = getIt<TodayScheduleBloc>()
      ..add(TodayScheduleEvent.loadTodayEvents(DateTime.now()));
    _inventoryFuture = _loadInventory();
  }

  Future<_DashboardInventoryResult> _loadInventory() async {
    final result = await getIt<MedicationRepository>().getAllInventories();
    return result.fold(
      (_) => const _DashboardInventoryResult.failed(),
      _DashboardInventoryResult.loaded,
    );
  }

  Future<void> _refreshDashboard() async {
    _bloc.add(TodayScheduleEvent.loadTodayEvents(DateTime.now()));
    setState(() => _inventoryFuture = _loadInventory());
    await _inventoryFuture;
  }

  Future<void> _openInventory() async {
    await context.push('/inventory');
    if (!mounted) return;
    setState(() => _inventoryFuture = _loadInventory());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final todayFormatted = DateFormat.yMMMMEEEEd(locale).format(DateTime.now());
    final userName = context.watch<SettingsCubit>().state.userName;

    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFF005F49),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF005F49).withValues(alpha: 0.25),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.medication_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.today,
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
                  ),
                  Text(
                    l10n.appTitle,
                    style: TextStyle(
                      fontSize: 11,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: l10n.refreshStatus,
              onPressed: _refreshDashboard,
              icon: const Icon(Icons.refresh_rounded),
            ),
            IconButton(
              tooltip: l10n.settings,
              onPressed: () => context.push('/settings'),
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => context.push('/medications/add'),
          icon: const Icon(Icons.add_rounded),
          label: Text(l10n.addMedication),
          backgroundColor: const Color(0xFF005F49),
          foregroundColor: Colors.white,
        ),
        body: BlocBuilder<TodayScheduleBloc, TodayScheduleState>(
          builder: (context, state) => state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (message) => _DashboardMessage(
              message: message,
              actionLabel: l10n.retry,
              onAction: () => _bloc.add(
                TodayScheduleEvent.loadTodayEvents(DateTime.now()),
              ),
            ),
            loaded: (events, medications, _) {
              final taken = events
                  .where((event) => event.status == EventStatus.taken)
                  .length;
              final pending = events
                  .where((event) => event.status == EventStatus.pending)
                  .toList();
              final now = DateTime.now();
              final futurePending = pending
                  .where((event) => event.scheduledAt.isAfter(now))
                  .toList();
              final next = futurePending.isNotEmpty
                  ? futurePending.first
                  : pending.isNotEmpty
                  ? pending.first
                  : null;

              return RefreshIndicator(
                onRefresh: _refreshDashboard,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 104),
                  children: [
                    // 1. Senior Greeting & Offline Status Badge
                    _SeniorGreetingBar(
                      todayFormatted: todayFormatted,
                      userName: userName,
                    ),
                    const SizedBox(height: 16),

                    // 2. Radial Percentage Progress Card
                    _ProgressCard(
                      taken: taken,
                      total: events.length,
                    ),
                    const SizedBox(height: 16),

                    // 3. Low Stock Notice Card
                    _LowStockSection(
                      inventoryFuture: _inventoryFuture,
                      medications: medications,
                      onManageStock: _openInventory,
                      onRetry: () => setState(
                        () => _inventoryFuture = _loadInventory(),
                      ),
                    ),

                    // 4. Hero Active Next Dose Card
                    if (next != null) ...[
                      const SizedBox(height: 16),
                      _SectionHeader(
                        title: l10n.nextDose,
                        trailing: TextButton(
                          onPressed: () => context.go('/schedule'),
                          child: Text(l10n.appointments),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _HeroNextDoseCard(
                        event: next,
                        medication: medications[next.medicationId],
                        onTaken: () {
                          _bloc.add(
                            TodayScheduleEvent.updateStatus(
                              eventId: next.id,
                              status: EventStatus.taken,
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Row(
                                children: [
                                  const Icon(Icons.check_circle_rounded, color: Colors.white),
                                  const SizedBox(width: 8),
                                  Text(l10n.doseTakenConfirmation),
                                ],
                              ),
                              backgroundColor: const Color(0xFF005F49),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        onSnooze: () {
                          _bloc.add(
                            TodayScheduleEvent.updateStatus(
                              eventId: next.id,
                              status: EventStatus.snoozed,
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Row(
                                children: [
                                  const Icon(Icons.snooze_rounded, color: Colors.white),
                                  const SizedBox(width: 8),
                                  Text(l10n.doseSnoozedConfirmation),
                                ],
                              ),
                              backgroundColor: const Color(0xFFF59E0B),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        onSkip: () {
                          _bloc.add(
                            TodayScheduleEvent.updateStatus(
                              eventId: next.id,
                              status: EventStatus.skipped,
                            ),
                          );
                        },
                      ),
                    ],

                    // 5. Caregiver Sync Bar
                    const SizedBox(height: 16),
                    _CaregiverSyncBar(
                      onTapAddCaregiver: () => context.push('/caregivers'),
                    ),

                    // 6. Upcoming Doses List
                    const SizedBox(height: 24),
                    _SectionHeader(
                      title: l10n.upcomingDosesHeading,
                      trailing: TextButton(
                        onPressed: () => context.go('/schedule'),
                        child: Text(l10n.viewAll),
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (events.isEmpty)
                      _EmptyToday(onAdd: () => context.push('/medications/add'))
                    else
                      ...events.map(
                        (event) => _DosePreview(
                          event: event,
                          medication: medications[event.medicationId],
                          onTakeNow: event.status == EventStatus.pending
                              ? () => _bloc.add(
                                    TodayScheduleEvent.updateStatus(
                                      eventId: event.id,
                                      status: EventStatus.taken,
                                    ),
                                  )
                              : null,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 1. Senior Greeting & Offline Status Bar
// ==========================================
class _SeniorGreetingBar extends StatelessWidget {
  const _SeniorGreetingBar({
    required this.todayFormatted,
    required this.userName,
  });
  final String todayFormatted;
  final String userName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hour = DateTime.now().hour;
    final String greeting;
    if (userName.isNotEmpty) {
      greeting = (hour < 12)
          ? l10n.greetingWithName(userName)
          : l10n.greetingWithNameAfternoon(userName);
    } else {
      greeting = (hour < 12)
          ? '${l10n.greetingMorning} 🌸'
          : '${l10n.greetingEvening} 🌸';
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greeting,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 14,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    todayFormatted,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        // Offline badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFE0F2FE),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFBAE6FD)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.wifi_off_rounded,
                size: 14,
                color: Color(0xFF0369A1),
              ),
              const SizedBox(width: 6),
              Text(
                l10n.worksOffline,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0369A1),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ==========================================
// 2. Radial Percentage Progress Card
// ==========================================
class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.taken, required this.total});

  final int taken;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = total == 0 ? 0.0 : (taken / total).clamp(0.0, 1.0);
    final percentage = (progress * 100).round();
    final remaining = total - taken;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainer : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.6)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          // Radial gauge
          SizedBox(
            width: 76,
            height: 76,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 8,
                  strokeCap: StrokeCap.round,
                  backgroundColor: colors.surfaceContainerHighest,
                  valueColor: const AlwaysStoppedAnimation(Color(0xFF005F49)),
                ),
                Center(
                  child: Text(
                    '$percentage%',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF005F49),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 18),
          // Progress text info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.todaySummaryHeading,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.todayProgressCount(taken, total),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  total == 0
                      ? l10n.noDosesToday
                      : remaining == 0
                          ? l10n.todayProgressPraiseAll
                          : l10n.todayProgressPraisePart('$remaining'),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: remaining == 0
                        ? const Color(0xFF005F49)
                        : colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 3. Hero Active Next Dose Card
// ==========================================
class _HeroNextDoseCard extends StatelessWidget {
  const _HeroNextDoseCard({
    required this.event,
    required this.medication,
    required this.onTaken,
    required this.onSnooze,
    required this.onSkip,
  });

  final DoseEvent event;
  final Medication? medication;
  final VoidCallback onTaken;
  final VoidCallback onSnooze;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final now = DateTime.now();
    final difference = event.scheduledAt.difference(now);
    final isFuture = difference.inMinutes > 0;
    const statusColor = Color(0xFFF59E0B); // Amber for due/upcoming

    // Instruction and meal guidance
    final mealInstruction = medication?.instructions != null &&
            medication!.instructions!.trim().isNotEmpty
        ? medication!.instructions!
        : l10n.waterGuidance;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainer : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.6)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Accent ribbon at the start edge
          PositionedDirectional(
            start: 0,
            top: 0,
            bottom: 0,
            width: 5,
            child: Container(color: statusColor),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top status chip row
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.alarm_rounded,
                            size: 15,
                            color: statusColor,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            isFuture
                                ? l10n.heroNextDoseHeader(
                                    difference.inMinutes,
                                    event.localWallClock,
                                  )
                                : l10n.heroNextDoseDue(event.localWallClock),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: statusColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Medication visual and name
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: const Color(0xFF005F49).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.medication_rounded,
                        color: Color(0xFF005F49),
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            medication?.name ?? l10n.medicationUnavailable,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF005888).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  medication?.form ?? l10n.medType,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF005888),
                                  ),
                                ),
                              ),
                              if (medication != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.surfaceContainerHighest,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    '${medication!.doseAmount} ${medication!.doseUnit} · ${medication!.strength}',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Meal instruction bar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: colors.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.restaurant_rounded,
                        size: 16,
                        color: Color(0xFF005F49),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          mealInstruction,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // GIANT SENIOR-FRIENDLY TAKEN BUTTON (58dp height!)
                FilledButton.icon(
                  onPressed: onTaken,
                  icon: const Icon(Icons.check_circle_rounded, size: 26),
                  label: Text(
                    l10n.takeDoseNow,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(58),
                    backgroundColor: const Color(0xFF005F49),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 2,
                  ),
                ),

                const SizedBox(height: 10),

                // Secondary actions row: Snooze & Skip
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onSnooze,
                        icon: const Icon(Icons.snooze_rounded, size: 18),
                        label: Text(
                          l10n.snoozeMinutes,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(46),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    TextButton.icon(
                      onPressed: onSkip,
                      icon: const Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: Color(0xFFDC2626),
                      ),
                      label: Text(
                        l10n.skipDose,
                        style: const TextStyle(
                          color: Color(0xFFDC2626),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 4. Caregiver Sync Bar
// ==========================================
class _CaregiverSyncBar extends StatelessWidget {
  const _CaregiverSyncBar({this.onTapAddCaregiver});
  final VoidCallback? onTapAddCaregiver;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF132A22) : const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? const Color(0xFF1E4638) : const Color(0xFFDCFCE7),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.supervised_user_circle_rounded,
            color: Color(0xFF005F49),
            size: 24,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l10n.noCaregiversLinked,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: isDark ? const Color(0xFFA7F3D0) : const Color(0xFF166534),
              ),
            ),
          ),
          TextButton(
            onPressed: onTapAddCaregiver,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: const Size(50, 32),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              l10n.addCaregiverAction,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: Color(0xFF005F49),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 5. Low Stock Section
// ==========================================
class _DashboardInventoryResult {
  const _DashboardInventoryResult.loaded(this.items) : failed = false;
  const _DashboardInventoryResult.failed() : items = const [], failed = true;

  final List<Map<String, dynamic>> items;
  final bool failed;
}

class _LowStockSection extends StatelessWidget {
  const _LowStockSection({
    required this.inventoryFuture,
    required this.medications,
    required this.onManageStock,
    required this.onRetry,
  });

  final Future<_DashboardInventoryResult> inventoryFuture;
  final Map<String, Medication> medications;
  final VoidCallback onManageStock;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FutureBuilder<_DashboardInventoryResult>(
      future: inventoryFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData && !snapshot.hasError) {
          return const SizedBox.shrink();
        }
        final result = snapshot.data;
        if (snapshot.hasError || result == null || result.failed) {
          return _buildUnavailable(context, l10n);
        }

        final lowStock = result.items.where((item) {
          final medication = medications[item['medicationId']];
          final quantity = item['currentQuantity'];
          final threshold = item['lowStockThreshold'];
          return medication != null &&
              medication.isActive &&
              quantity is num &&
              threshold is num &&
              quantity <= threshold;
        }).toList()
          ..sort((first, second) {
            final firstQuantity =
                (first['currentQuantity'] as num).toDouble();
            final firstThreshold =
                (first['lowStockThreshold'] as num).toDouble();
            final secondQuantity =
                (second['currentQuantity'] as num).toDouble();
            final secondThreshold =
                (second['lowStockThreshold'] as num).toDouble();
            final firstRatio = firstThreshold == 0
                ? 0.0
                : firstQuantity / firstThreshold;
            final secondRatio = secondThreshold == 0
                ? 0.0
                : secondQuantity / secondThreshold;
            return firstRatio.compareTo(secondRatio);
          });
        if (lowStock.isEmpty) return const SizedBox.shrink();

        final colors = Theme.of(context).colorScheme;
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2C2216) : const Color(0xFFFFFBEB),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? const Color(0xFF4A381E) : const Color(0xFFFDE68A),
            ),
          ),
          padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.inventory_2_outlined,
                    color: Color(0xFFD97706),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.dashboardLowStockTitle,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                l10n.dashboardLowStockDescription,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 8),
              for (final item in lowStock.take(3))
                _LowStockMedicationRow(
                  medication: medications[item['medicationId']]!,
                  item: item,
                  onTap: onManageStock,
                ),
              if (lowStock.length > 3)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 32),
                  child: Text(
                    l10n.dashboardMoreLowStock(lowStock.length - 3),
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                ),
              const SizedBox(height: 4),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  onPressed: onManageStock,
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(l10n.dashboardManageStock),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildUnavailable(BuildContext context, AppLocalizations l10n) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 8, 12),
        child: Row(
          children: [
            Icon(Icons.info_outline_rounded, color: colors.onSurfaceVariant),
            const SizedBox(width: 10),
            Expanded(child: Text(l10n.dashboardStockCheckUnavailable)),
            TextButton(
              onPressed: onRetry,
              child: Text(l10n.dashboardRetryStockCheck),
            ),
          ],
        ),
      ),
    );
  }
}

class _LowStockMedicationRow extends StatelessWidget {
  const _LowStockMedicationRow({
    required this.medication,
    required this.item,
    required this.onTap,
  });

  final Medication medication;
  final Map<String, dynamic> item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final quantity = (item['currentQuantity'] as num).toDouble();
    final threshold = (item['lowStockThreshold'] as num).toDouble();
    final unit = item['unit'] as String? ?? medication.doseUnit;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      minTileHeight: 52,
      onTap: onTap,
      title: Text(
        medication.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        l10n.dashboardStockAmount(
          _formatStockQuantity(quantity),
          unit,
          _formatStockQuantity(threshold),
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: const Icon(Icons.chevron_right_rounded),
    );
  }
}

String _formatStockQuantity(double value) => value == value.roundToDouble()
    ? value.toStringAsFixed(0)
    : value.toStringAsFixed(1);

// ==========================================
// 6. Dose Preview (Upcoming/Recent Item)
// ==========================================
class _DosePreview extends StatelessWidget {
  const _DosePreview({
    required this.event,
    required this.medication,
    this.onTakeNow,
  });

  final DoseEvent event;
  final Medication? medication;
  final VoidCallback? onTakeNow;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final taken = event.status == EventStatus.taken;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainer : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: taken
                ? const Color(0xFF10B981).withValues(alpha: 0.15)
                : const Color(0xFF005F49).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            taken ? Icons.check_rounded : Icons.medication_outlined,
            color: taken ? const Color(0xFF10B981) : const Color(0xFF005F49),
            size: 24,
          ),
        ),
        title: Text(
          medication?.name ??
              AppLocalizations.of(context)!.medicationUnavailable,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          medication == null
              ? event.localWallClock
              : '${event.localWallClock} · ${medication!.doseAmount} ${medication!.doseUnit}',
          style: TextStyle(
            fontSize: 12,
            color: colors.onSurfaceVariant,
          ),
        ),
        trailing: taken
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_rounded, size: 14, color: Color(0xFF10B981)),
                    const SizedBox(width: 4),
                    Text(
                      AppLocalizations.of(context)!.taken,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF10B981),
                      ),
                    ),
                  ],
                ),
              )
            : onTakeNow != null
                ? OutlinedButton(
                    onPressed: onTakeNow,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      minimumSize: const Size(40, 36),
                      side: const BorderSide(color: Color(0xFF005F49)),
                    ),
                    child: Text(
                      AppLocalizations.of(context)!.recordDose,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF005F49),
                      ),
                    ),
                  )
                : Icon(
                    Icons.chevron_right_rounded,
                    color: colors.onSurfaceVariant,
                  ),
      ),
    );
  }
}

// ==========================================
// 7. General Helpers
// ==========================================
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.trailing});
  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ),
          ?trailing,
        ],
      );
}

class _EmptyToday extends StatelessWidget {
  const _EmptyToday({required this.onAdd});
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(Icons.event_available_outlined, size: 42),
              const SizedBox(height: 8),
              Text(AppLocalizations.of(context)!.noDosesToday),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded),
                label: Text(AppLocalizations.of(context)!.addMedication),
              ),
            ],
          ),
        ),
      );
}

class _DashboardMessage extends StatelessWidget {
  const _DashboardMessage({
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton.tonal(onPressed: onAction, child: Text(actionLabel)),
            ],
          ),
        ),
      );
}
