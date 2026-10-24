import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:medication_reminder/app/design_tokens.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';
import 'package:medication_reminder/features/schedule/presentation/bloc/today_schedule_bloc.dart';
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
    final colors = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final today = DateFormat.yMMMMEEEEd(locale).format(DateTime.now());

    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF005F49),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF005F49).withValues(alpha: 0.25),
                      blurRadius: 4,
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
              Text(l10n.today),
            ],
          ),
          actions: [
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
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 104),
                  children: [
                    Text(
                      today,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      l10n.todaySummaryHeading,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    _ProgressCard(taken: taken, total: events.length),
                    const SizedBox(height: 12),
                    _LowStockSection(
                      inventoryFuture: _inventoryFuture,
                      medications: medications,
                      onManageStock: _openInventory,
                      onRetry: () => setState(
                        () => _inventoryFuture = _loadInventory(),
                      ),
                    ),
                    if (next != null) ...[
                      const SizedBox(height: 20),
                      _SectionTitle(
                        title: l10n.nextDose,
                        trailing: TextButton(
                          onPressed: () => context.go('/schedule'),
                          child: Text(l10n.appointments),
                        ),
                      ),
                      _NextDoseCard(
                        event: next,
                        medication: medications[next.medicationId],
                        l10n: l10n,
                        onTaken: () => _bloc.add(
                          TodayScheduleEvent.updateStatus(
                            eventId: next.id,
                            status: EventStatus.taken,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    _SectionTitle(
                      title: l10n.upcomingDosesHeading,
                      trailing: TextButton(
                        onPressed: () => context.go('/schedule'),
                        child: Text(l10n.viewAll),
                      ),
                    ),
                    if (events.isEmpty)
                      _EmptyToday(onAdd: () => context.push('/medications/add'))
                    else
                      ...events
                          .take(5)
                          .map(
                            (event) => _DosePreview(
                              event: event,
                              medication: medications[event.medicationId],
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

        final lowStock =
            result.items.where((item) {
              final medication = medications[item['medicationId']];
              final quantity = item['currentQuantity'];
              final threshold = item['lowStockThreshold'];
              return medication != null &&
                  medication.isActive &&
                  quantity is num &&
                  threshold is num &&
                  quantity <= threshold;
            }).toList()..sort((first, second) {
              final firstQuantity = (first['currentQuantity'] as num)
                  .toDouble();
              final firstThreshold = (first['lowStockThreshold'] as num)
                  .toDouble();
              final secondQuantity = (second['currentQuantity'] as num)
                  .toDouble();
              final secondThreshold = (second['lowStockThreshold'] as num)
                  .toDouble();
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
        return Card(
          color: AppDesignTokens.warningAmberContainer,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.inventory_2_outlined,
                      color: AppDesignTokens.warningAmber,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.dashboardLowStockTitle,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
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

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.taken, required this.total});

  final int taken;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final progress = total == 0 ? 0.0 : taken / total;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            SizedBox(
              width: 68,
              height: 68,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 7,
                    backgroundColor: colors.surfaceContainerHighest,
                  ),
                  Center(
                    child: Text(
                      '${(progress * 100).round()}%',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.doseTakenCount('$taken', '$total')),
                  const SizedBox(height: 6),
                  Text(
                    total == 0 ? l10n.noDosesToday : l10n.todaySummaryHeading,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NextDoseCard extends StatelessWidget {
  const _NextDoseCard({
    required this.event,
    required this.medication,
    required this.l10n,
    required this.onTaken,
  });

  final DoseEvent event;
  final Medication? medication;
  final AppLocalizations l10n;
  final VoidCallback onTaken;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.primary,
      child: Padding(
        padding: const EdgeInsets.all(AppDesignTokens.space20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.alarm_rounded, color: colors.onPrimary),
                const SizedBox(width: 8),
                Text(l10n.nextDose, style: TextStyle(color: colors.onPrimary)),
                const Spacer(),
                Text(
                  event.localWallClock,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              medication?.name ?? l10n.medicationUnavailable,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: colors.onPrimary,
              ),
            ),
            if (medication != null)
              Text(
                '${medication!.doseAmount} ${medication!.doseUnit}',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colors.onPrimary,
                ),
              ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onTaken,
              icon: const Icon(Icons.check_rounded),
              label: Text(l10n.taken),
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
}

class _DosePreview extends StatelessWidget {
  const _DosePreview({required this.event, required this.medication});

  final DoseEvent event;
  final Medication? medication;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final taken = event.status == EventStatus.taken;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: taken
              ? colors.secondaryContainer
              : colors.primaryContainer,
          child: Icon(
            taken ? Icons.check_rounded : Icons.medication_outlined,
            color: taken
                ? colors.onSecondaryContainer
                : colors.onPrimaryContainer,
          ),
        ),
        title: Text(
          medication?.name ??
              AppLocalizations.of(context)!.medicationUnavailable,
        ),
        subtitle: Text(
          medication == null
              ? event.localWallClock
              : '${event.localWallClock} · ${medication!.doseAmount} ${medication!.doseUnit}',
        ),
        trailing: Icon(
          taken ? Icons.check_circle_rounded : Icons.chevron_right_rounded,
          color: taken ? colors.secondary : colors.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.trailing});
  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(title, style: Theme.of(context).textTheme.titleLarge),
      ),
      if (trailing != null) trailing!,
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
