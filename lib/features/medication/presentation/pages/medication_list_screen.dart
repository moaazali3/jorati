import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/medication/presentation/bloc/medication_bloc.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_schedule.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class MedicationListScreen extends StatefulWidget {
  const MedicationListScreen({super.key});

  @override
  State<MedicationListScreen> createState() => _MedicationListScreenState();
}

class _MedicationListScreenState extends State<MedicationListScreen> {
  late final MedicationBloc _bloc;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedFilter = 'all'; // 'all', 'daily', 'as-needed', 'low-stock'

  @override
  void initState() {
    super.initState();
    _bloc = getIt<MedicationBloc>();
    _bloc.add(const MedicationEvent.loadMedications());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onFilterSelected(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: 16,
          title: Row(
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
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Text(
                          isArabic ? 'تذكير بالدواء' : 'MedReminder',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: colors.primary,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '|',
                          style: TextStyle(
                            fontSize: 13,
                            color: colors.outlineVariant,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            isArabic ? 'MedReminder' : 'تذكير بالدواء',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: colors.onSurfaceVariant,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      l10n.medications,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            // Language Toggle Capsule Button
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: Material(
                color: colors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    final cubit = context.read<SettingsCubit>();
                    final nextLang = isArabic ? 'en' : 'ar';
                    unawaited(cubit.setLanguage(nextLang));
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: Text(
                      'عربي / EN',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: colors.primary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: l10n.inventory,
              onPressed: () => context.push('/inventory'),
              icon: const Icon(Icons.inventory_2_outlined),
            ),
            const SizedBox(width: 4),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => context.push('/medications/add'),
          tooltip: l10n.addMedication,
          backgroundColor: const Color(0xFF005F49),
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_circle_outline_rounded, size: 24),
          label: Text(
            l10n.addMedication,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        body: BlocBuilder<MedicationBloc, MedicationState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: () => const Center(child: CircularProgressIndicator()),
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
                        onPressed: () => _bloc.add(
                          const MedicationEvent.loadMedications(),
                        ),
                        child: Text(l10n.retry),
                      ),
                    ],
                  ),
                ),
              ),
              loaded: (medications) {
                return _MedicationListView(
                  medications: medications,
                  searchQuery: _searchQuery,
                  searchController: _searchController,
                  selectedFilter: _selectedFilter,
                  onSearchChanged: (val) {
                    setState(() => _searchQuery = val.trim().toLowerCase());
                  },
                  onFilterSelected: _onFilterSelected,
                  onDeleteMedication: (med) => _confirmDelete(med, l10n),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Future<void> _confirmDelete(
    Medication medication,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteMedication),
        content: Text(l10n.deleteMedicationConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(l10n.deleteMedication),
          ),
        ],
      ),
    );

    if ((confirmed ?? false) && mounted) {
      _bloc.add(MedicationEvent.deleteMedication(medication.id));
    }
  }
}

class _MedicationListView extends StatefulWidget {
  const _MedicationListView({
    required this.medications,
    required this.searchQuery,
    required this.searchController,
    required this.selectedFilter,
    required this.onSearchChanged,
    required this.onFilterSelected,
    required this.onDeleteMedication,
  });

  final List<Medication> medications;
  final String searchQuery;
  final TextEditingController searchController;
  final String selectedFilter;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onFilterSelected;
  final ValueChanged<Medication> onDeleteMedication;

  @override
  State<_MedicationListView> createState() => _MedicationListViewState();
}

class _MedicationListViewState extends State<_MedicationListView> {
  // Preload summaries to enable instant filter badge counts
  final Map<String, _MedicationItemData> _summaries = {};
  bool _isLoadingSummaries = true;

  @override
  void initState() {
    super.initState();
    unawaited(_loadAllSummaries());
  }

  @override
  void didUpdateWidget(covariant _MedicationListView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.medications != widget.medications) {
      unawaited(_loadAllSummaries());
    }
  }

  Future<void> _loadAllSummaries() async {
    final repo = getIt<MedicationRepository>();
    for (final med in widget.medications) {
      final schedRes = await repo.getScheduleForMedication(med.id);
      final invRes = await repo.getInventoryForMedication(med.id);

      _summaries[med.id] = _MedicationItemData(
        medication: med,
        schedule: schedRes.fold((_) => null, (v) => v),
        inventory: invRes.fold((_) => null, (v) => v),
      );
    }
    if (mounted) {
      setState(() {
        _isLoadingSummaries = false;
      });
    }
  }

  void _onVoiceSearchPressed() {
    final l10n = AppLocalizations.of(context)!;
    unawaited(
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: const Icon(
            Icons.mic_rounded,
            size: 48,
            color: Color(0xFF005F49),
          ),
          title: Text(l10n.voiceSearch),
          content: Text(
            l10n.searchMedicineHint,
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.cancel),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Calculate filter counts
    var lowStockCount = 0;
    var dailyCount = 0;
    var asNeededCount = 0;

    for (final med in widget.medications) {
      final data = _summaries[med.id];
      if (data != null) {
        if (data.isLowStock) lowStockCount++;
        if (data.isAsNeeded) {
          asNeededCount++;
        } else {
          dailyCount++;
        }
      } else {
        dailyCount++;
      }
    }

    // Filter matching medications
    final filtered = widget.medications.where((med) {
      final nameMatches = med.name.toLowerCase().contains(widget.searchQuery) ||
          med.strength.toLowerCase().contains(widget.searchQuery) ||
          med.form.toLowerCase().contains(widget.searchQuery);

      if (!nameMatches) return false;

      final data = _summaries[med.id];
      if (widget.selectedFilter == 'daily') {
        return data == null || !data.isAsNeeded;
      }
      if (widget.selectedFilter == 'as-needed') {
        return data != null && data.isAsNeeded;
      }
      if (widget.selectedFilter == 'low-stock') {
        return data != null && data.isLowStock;
      }
      return true;
    }).toList();

    return RefreshIndicator(
      onRefresh: _loadAllSummaries,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
        children: [
          // 1. Overview Summary & Header Card (خزانة الأدوية)
          _CabinetHeaderCard(
            totalMeds: widget.medications.length,
            lowStockCount: lowStockCount,
            searchController: widget.searchController,
            onSearchChanged: widget.onSearchChanged,
            onVoiceSearch: _onVoiceSearchPressed,
          ),
          const SizedBox(height: 16),

          // 2. Filter Pills Navigation Row
          _FilterPillsRow(
            totalCount: widget.medications.length,
            dailyCount: dailyCount,
            asNeededCount: asNeededCount,
            lowStockCount: lowStockCount,
            selectedFilter: widget.selectedFilter,
            onFilterSelected: widget.onFilterSelected,
          ),
          const SizedBox(height: 18),

          // 3. Medication Inventory Cards List
          if (_isLoadingSummaries && filtered.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: CircularProgressIndicator(),
              ),
            )
          else if (filtered.isEmpty)
            _EmptyCabinetState(
              hasSearch: widget.searchQuery.isNotEmpty,
              onAdd: () => context.push('/medications/add'),
            )
          else
            ...filtered.map((med) {
              final data = _summaries[med.id] ??
                  _MedicationItemData(
                    medication: med,
                    schedule: null,
                    inventory: null,
                  );

              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _PremiumMedicationCard(
                  data: data,
                  onOpen: () => context.push('/medications/edit/${med.id}'),
                  onEdit: () => context.push('/medications/edit/${med.id}'),
                  onDelete: () => widget.onDeleteMedication(med),
                  onStockUpdated: _loadAllSummaries,
                ),
              );
            }),

          // 4. Senior Care Guidance & Delivery Banner
          const SizedBox(height: 8),
          _MonthlyDeliveryBanner(),

          // 5. Bottom Direct Trigger Button
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => context.push('/medications/add'),
            icon: const Icon(Icons.add_circle_rounded, size: 24),
            label: Text(
              l10n.addNewMedicationButton,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(56),
              backgroundColor: const Color(0xFF005F49),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9999),
              ),
              elevation: 2,
            ),
          ),
        ],
      ),
    );
  }
}

/// 1. Overview Summary & Header Card (خزانة الأدوية)
class _CabinetHeaderCard extends StatelessWidget {
  const _CabinetHeaderCard({
    required this.totalMeds,
    required this.lowStockCount,
    required this.searchController,
    required this.onSearchChanged,
    required this.onVoiceSearch,
  });

  final int totalMeds;
  final int lowStockCount;
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onVoiceSearch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? colors.surfaceContainerLow
            : const Color(0xFFF8FAF9),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? colors.outlineVariant : const Color(0xFFE2E8F0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row with Pill Icon and Stock Badge
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF98F4D3),
                  borderRadius: BorderRadius.circular(9999),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF98F4D3).withValues(alpha: 0.4),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.medication_rounded,
                  color: Color(0xFF005F49),
                  size: 26,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.medCabinetTitle,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${l10n.medCabinetSubtitle} • ${l10n.medsRegisteredCount(totalMeds)}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (lowStockCount > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(9999),
                    border: Border.all(
                      color: const Color(0xFFF59E0B).withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.inventory_2_rounded,
                        size: 16,
                        color: Color(0xFFF59E0B),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        l10n.stockAlertCount(lowStockCount),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFF59E0B),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),

          // Senior-Accessible Search Bar with Voice Mic
          Container(
            height: 52,
            decoration: BoxDecoration(
              color: isDark ? colors.surfaceContainer : Colors.white,
              borderRadius: BorderRadius.circular(9999),
              border: Border.all(
                color: isDark ? colors.outlineVariant : const Color(0xFFE2E8F0),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  color: colors.onSurfaceVariant,
                  size: 24,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: searchController,
                    onChanged: onSearchChanged,
                    style: TextStyle(
                      fontSize: 16,
                      color: colors.onSurface,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      hintText: l10n.searchMedicineHint,
                      hintStyle: TextStyle(
                        fontSize: 15,
                        color: colors.outline,
                        fontWeight: FontWeight.normal,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                  ),
                ),
                if (searchController.text.isNotEmpty)
                  IconButton(
                    icon: const Icon(Icons.close_rounded, size: 20),
                    onPressed: () {
                      searchController.clear();
                      onSearchChanged('');
                    },
                  ),
                Material(
                  color: const Color(0xFF98F4D3).withValues(alpha: 0.45),
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: onVoiceSearch,
                    child: const SizedBox(
                      width: 38,
                      height: 38,
                      child: Icon(
                        Icons.mic_rounded,
                        color: Color(0xFF005F49),
                        size: 22,
                      ),
                    ),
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

/// 2. Filter Pills Row
class _FilterPillsRow extends StatelessWidget {
  const _FilterPillsRow({
    required this.totalCount,
    required this.dailyCount,
    required this.asNeededCount,
    required this.lowStockCount,
    required this.selectedFilter,
    required this.onFilterSelected,
  });

  final int totalCount;
  final int dailyCount;
  final int asNeededCount;
  final int lowStockCount;
  final String selectedFilter;
  final ValueChanged<String> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          _FilterChipItem(
            label: l10n.filterAll,
            subLabel: '• $totalCount',
            isSelected: selectedFilter == 'all',
            onTap: () => onFilterSelected('all'),
          ),
          const SizedBox(width: 8),
          _FilterChipItem(
            label: l10n.filterDaily,
            subLabel: '• $dailyCount',
            isSelected: selectedFilter == 'daily',
            onTap: () => onFilterSelected('daily'),
          ),
          const SizedBox(width: 8),
          _FilterChipItem(
            label: l10n.filterAsNeeded,
            subLabel: '• $asNeededCount',
            isSelected: selectedFilter == 'as-needed',
            onTap: () => onFilterSelected('as-needed'),
          ),
          const SizedBox(width: 8),
          _FilterChipItem(
            label: l10n.filterLowStock,
            subLabel: '• $lowStockCount',
            isSelected: selectedFilter == 'low-stock',
            isWarning: true,
            hasWarningDot: lowStockCount > 0,
            onTap: () => onFilterSelected('low-stock'),
          ),
        ],
      ),
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  const _FilterChipItem({
    required this.label,
    required this.subLabel,
    required this.isSelected,
    required this.onTap,
    this.isWarning = false,
    this.hasWarningDot = false,
  });

  final String label;
  final String subLabel;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isWarning;
  final bool hasWarningDot;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color bg;
    Color fg;
    BorderSide border;

    if (isSelected) {
      bg = const Color(0xFF005F49);
      fg = Colors.white;
      border = BorderSide.none;
    } else if (isWarning) {
      bg = isDark ? colors.surfaceContainerLow : Colors.white;
      fg = const Color(0xFF991B1B);
      border = BorderSide(color: const Color(0xFFEF4444).withValues(alpha: 0.3));
    } else {
      bg = isDark ? colors.surfaceContainerLow : Colors.white;
      fg = colors.onSurfaceVariant;
      border = BorderSide(
        color: isDark ? colors.outlineVariant : const Color(0xFFE2E8F0),
      );
    }

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(9999),
      elevation: isSelected ? 2 : 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9999),
            border: Border.fromBorderSide(border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasWarningDot) ...[
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsetsDirectional.only(end: 6),
                  decoration: const BoxDecoration(
                    color: Color(0xFFEF4444),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: fg,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                subLabel,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white.withValues(alpha: 0.85) : colors.outline,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 3. Premium Medication Card matching Stitch
class _PremiumMedicationCard extends StatelessWidget {
  const _PremiumMedicationCard({
    required this.data,
    required this.onOpen,
    required this.onEdit,
    required this.onDelete,
    required this.onStockUpdated,
  });

  final _MedicationItemData data;
  final VoidCallback onOpen;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onStockUpdated;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final med = data.medication;

    // Status edge color
    Color statusEdgeColor;
    if (data.isLowStock) {
      statusEdgeColor = const Color(0xFFF59E0B); // Amber
    } else if (data.isAsNeeded) {
      statusEdgeColor = const Color(0xFF005888); // Blue
    } else {
      statusEdgeColor = const Color(0xFF10B981); // Emerald
    }

    return Container(
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainerLow : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? colors.outlineVariant : const Color(0xFFE2E8F0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Start Accent Line (w-2.5)
            Container(
              width: 6,
              color: statusEdgeColor,
            ),
            // Card Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Row: Visual Pill Shape + Name + Tag + Popup Menu
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Pill Shape Visual Box (w-14 h-14)
                        _PillVisualBox(form: med.form, strength: med.strength),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      med.name,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: colors.onSurface,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: data.isAsNeeded
                                          ? const Color(0xFFCDE5FF)
                                          : colors.surfaceContainer,
                                      borderRadius: BorderRadius.circular(9999),
                                    ),
                                    child: Text(
                                      med.strength.isNotEmpty ? med.strength : med.form,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: data.isAsNeeded
                                            ? const Color(0xFF004B74)
                                            : colors.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    _instructionIcon(med.form),
                                    size: 18,
                                    color: const Color(0xFF005F49),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      '${med.doseAmount} ${med.doseUnit} · ${med.strength} · ${med.form}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: colors.onSurfaceVariant,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        PopupMenuButton<String>(
                          icon: Icon(
                            Icons.more_vert_rounded,
                            color: colors.onSurfaceVariant,
                          ),
                          onSelected: (val) {
                            if (val == 'edit') onEdit();
                            if (val == 'delete') onDelete();
                          },
                          itemBuilder: (ctx) => [
                            PopupMenuItem(
                              value: 'edit',
                              child: Text(l10n.editMedication),
                            ),
                            PopupMenuItem(
                              value: 'delete',
                              child: Text(
                                l10n.deleteMedication,
                                style: TextStyle(color: colors.error),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // 2-Column Info Grid (Scheduled Time + Med Type/Stock)
                    Row(
                      children: [
                        Expanded(
                          child: _DetailBox(
                            icon: Icons.schedule_rounded,
                            label: l10n.scheduledTime,
                            value: data.scheduleSummary(context, l10n),
                            iconColor: const Color(0xFF005F49),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _DetailBox(
                            icon: data.isLowStock
                                ? Icons.warning_amber_rounded
                                : Icons.verified_rounded,
                            label: data.isLowStock ? l10n.stockStatus : l10n.medType,
                            value: data.isLowStock
                                ? l10n.listLowStock
                                : (data.isAsNeeded ? l10n.filterAsNeeded : l10n.stockStable),
                            iconColor: data.isLowStock
                                ? const Color(0xFFF59E0B)
                                : const Color(0xFF10B981),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Stock Warning / Status Banner
                    if (data.isLowStock) ...[
                      _LowStockBanner(
                        data: data,
                        onRefill: () => _handleRefill(context, med.name, l10n),
                        onEditStock: () => _editStockDialog(context, data, l10n),
                      ),
                    ] else ...[
                      _HealthyStockBanner(
                        data: data,
                        onUpdateStock: () => _editStockDialog(context, data, l10n),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleRefill(BuildContext context, String medName, AppLocalizations l10n) {
    unawaited(
      showDialog<void>(
        context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(
          Icons.local_pharmacy_rounded,
          size: 48,
          color: Color(0xFF005F49),
        ),
        title: Text(l10n.refillRequest),
        content: Text(
          '$medName: ${l10n.refillSent}',
          textAlign: TextAlign.center,
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF005F49),
            ),
            child: Text(l10n.ok),
          ),
        ],
      ),
    ));
  }

  Future<void> _editStockDialog(
    BuildContext context,
    _MedicationItemData itemData,
    AppLocalizations l10n,
  ) async {
    final inventory = itemData.inventory;
    final quantityController = TextEditingController(
      text: _formatQuantity(
        (inventory?['currentQuantity'] as num?)?.toDouble() ?? 0,
      ),
    );
    final thresholdController = TextEditingController(
      text: _formatQuantity(
        (inventory?['lowStockThreshold'] as num?)?.toDouble() ?? 5,
      ),
    );
    final formKey = GlobalKey<FormState>();

    final shouldSave = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${l10n.editStock}: ${itemData.medication.name}'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: quantityController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(labelText: l10n.currentStock),
                validator: (val) {
                  final parsed = double.tryParse(val?.trim() ?? '');
                  return parsed == null || parsed < 0
                      ? l10n.invalidStockValue
                      : null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: thresholdController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(labelText: l10n.lowStockThreshold),
                validator: (val) {
                  final parsed = double.tryParse(val?.trim() ?? '');
                  return parsed == null || parsed < 0
                      ? l10n.invalidStockValue
                      : null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(ctx, true);
              }
            },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF005F49),
            ),
            child: Text(l10n.saveStock),
          ),
        ],
      ),
    );

    if (shouldSave ?? false) {
      final repo = getIt<MedicationRepository>();
      final res = await repo.updateInventoryStock(
        itemData.medication.id,
        double.parse(quantityController.text.trim()),
        double.parse(thresholdController.text.trim()),
      );
      res.fold(
        (failure) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.saveFailed}: ${failure.message}')),
        ),
        (_) {
          onStockUpdated();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.stockUpdated)),
          );
        },
      );
    }
  }

  String _formatQuantity(double value) =>
      value == value.roundToDouble() ? value.toStringAsFixed(0) : value.toStringAsFixed(1);

  IconData _instructionIcon(String form) {
    final lower = form.toLowerCase();
    if (lower.contains('inhaler') || lower.contains('بخاخ')) {
      return Icons.air_rounded;
    }
    if (lower.contains('syrup') || lower.contains('شراب')) {
      return Icons.water_drop_rounded;
    }
    return Icons.restaurant_rounded;
  }
}

/// Pill Visual Box inside Card
class _PillVisualBox extends StatelessWidget {
  const _PillVisualBox({required this.form, required this.strength});

  final String form;
  final String strength;

  @override
  Widget build(BuildContext context) {
    final lower = form.toLowerCase();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (lower.contains('inhaler') || lower.contains('بخاخ')) {
      return Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: const Color(0xFFCDE5FF).withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Icon(
          Icons.air_rounded,
          color: Color(0xFF005888),
          size: 28,
        ),
      );
    }

    if (lower.contains('syrup') || lower.contains('شراب')) {
      return Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: const Color(0xFFE2EFFF),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Icon(
          Icons.water_drop_rounded,
          color: Color(0xFF005888),
          size: 26,
        ),
      );
    }

    // Default Pill Graphic (Oval Pill with center line)
    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF214440) : const Color(0xFFEAEDFF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Center(
        child: Container(
          width: 32,
          height: 18,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(9999),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: 1,
              height: 12,
              color: const Color(0xFFBDC9C2),
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailBox extends StatelessWidget {
  const _DetailBox({
    required this.icon,
    required this.label,
    required this.value,
    required this.iconColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainer : const Color(0xFFF8FAF9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: iconColor),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: colors.outline,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LowStockBanner extends StatelessWidget {
  const _LowStockBanner({
    required this.data,
    required this.onRefill,
    required this.onEditStock,
  });

  final _MedicationItemData data;
  final VoidCallback onRefill;
  final VoidCallback onEditStock;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final remaining = data.currentQuantity;
    final threshold = data.lowStockThreshold;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF59E0B).withValues(alpha: isDark ? 0.2 : 0.12),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFF59E0B).withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.error_outline_rounded,
                color: Color(0xFFF59E0B),
                size: 22,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.remainingPillsOnly(
                        remaining == remaining.roundToDouble()
                            ? remaining.toInt().toString()
                            : remaining.toString(),
                      ),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: colors.onSurface,
                      ),
                    ),
                    Text(
                      l10n.remainingDaysAlert,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF991B1B),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isDark ? colors.surfaceContainer : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${remaining.toInt()} / ${(threshold * 2).toInt()}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF991B1B),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: onRefill,
                icon: const Icon(Icons.local_pharmacy_rounded, size: 18),
                label: Text(l10n.refillRequest),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(46),
                  backgroundColor: const Color(0xFFF59E0B).withValues(alpha: 0.2),
                  foregroundColor: colors.onSurface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  elevation: 0,
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filledTonal(
              onPressed: onEditStock,
              tooltip: l10n.editStock,
              icon: const Icon(Icons.edit_outlined, size: 20),
              style: IconButton.styleFrom(
                backgroundColor: isDark
                    ? colors.surfaceContainer
                    : const Color(0xFFF8FAF9),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HealthyStockBanner extends StatelessWidget {
  const _HealthyStockBanner({
    required this.data,
    required this.onUpdateStock,
  });

  final _MedicationItemData data;
  final VoidCallback onUpdateStock;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainer : const Color(0xFFF8FAF9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: Color(0xFF10B981),
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${l10n.listStockLabel}: ',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),
                  TextSpan(
                    text: data.inventory != null
                        ? '${data.currentQuantity.toInt()} ${data.unit}'
                        : l10n.listStockAvailable,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          TextButton.icon(
            onPressed: onUpdateStock,
            icon: const Icon(Icons.add_box_outlined, size: 16),
            label: Text(l10n.updateMedication),
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              foregroundColor: const Color(0xFF005F49),
              textStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 4. Senior Care Guidance & Delivery Banner
class _MonthlyDeliveryBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? colors.surfaceContainerLow
            : const Color(0xFFE2E7FF).withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? colors.outlineVariant : const Color(0xFFDAE2FD),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isDark ? colors.surfaceContainer : Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.local_shipping_rounded,
              color: Color(0xFF005F49),
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.monthlyDeliveryTitle,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  l10n.monthlyDeliveryDesc,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: colors.onSurfaceVariant,
                    height: 1.35,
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

class _EmptyCabinetState extends StatelessWidget {
  const _EmptyCabinetState({required this.hasSearch, required this.onAdd});

  final bool hasSearch;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFF98F4D3).withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.medication_rounded,
              size: 38,
              color: Color(0xFF005F49),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            hasSearch ? l10n.noSearchResults : l10n.noMedicationsYet,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),
          if (!hasSearch) ...[
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addMedication),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF005F49),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MedicationItemData {
  _MedicationItemData({
    required this.medication,
    required this.schedule,
    required this.inventory,
  });

  final Medication medication;
  final DoseSchedule? schedule;
  final Map<String, dynamic>? inventory;

  bool get isAsNeeded => schedule is AsNeeded;

  double get currentQuantity =>
      (inventory?['currentQuantity'] as num?)?.toDouble() ?? 30;

  double get lowStockThreshold =>
      (inventory?['lowStockThreshold'] as num?)?.toDouble() ?? 5;

  String get unit =>
      (inventory?['unit'] as String?) ?? medication.doseUnit;

  bool get isLowStock =>
      inventory != null && currentQuantity <= lowStockThreshold;

  String scheduleSummary(BuildContext context, AppLocalizations l10n) {
    if (schedule == null) return l10n.listNoSchedule;

    String timesLabel(List<String> times) {
      if (times.isEmpty) return '';
      return times
          .map((value) {
            final parts = value.split(':');
            if (parts.length != 2) return value;
            final hour = int.tryParse(parts[0]);
            final minute = int.tryParse(parts[1]);
            if (hour == null || minute == null) return value;
            return TimeOfDay(hour: hour, minute: minute).format(context);
          })
          .join(' · ');
    }

    return switch (schedule!) {
      DailyTimes(:final timesOfDay) => l10n.listScheduleDaily(timesLabel(timesOfDay)),
      SpecificWeekdays(:final weekdays, :final timesOfDay) => l10n.listScheduleWeekdays(
          weekdays
              .map((w) => DateFormat.E(l10n.localeName).format(DateTime(2024, 1, w)))
              .join('، '),
          timesLabel(timesOfDay),
        ),
      EveryXHours(:final hours) => l10n.listScheduleEveryHours(hours),
      EveryXDays(:final days, :final timesOfDay) =>
        l10n.listScheduleEveryDays(days, timesLabel(timesOfDay)),
      CyclePattern(:final daysOn, :final daysOff, :final timesOfDay) =>
        l10n.listScheduleCycle(daysOn, daysOff, timesLabel(timesOfDay)),
      AsNeeded(:final minHoursBetweenDoses) => l10n.listScheduleAsNeeded(minHoursBetweenDoses),
      SelectedDates(:final occurrences) => l10n.listScheduleSelectedDates(occurrences.length),
    };
  }
}
