import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/presentation/bloc/medication_bloc.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class MedicationListScreen extends StatefulWidget {
  const MedicationListScreen({super.key});

  @override
  State<MedicationListScreen> createState() => _MedicationListScreenState();
}

class _MedicationListScreenState extends State<MedicationListScreen> {
  late final MedicationBloc _bloc;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _bloc = getIt<MedicationBloc>();
    _bloc.add(const MedicationEvent.loadMedications());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.myMedications),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.push('/medications/add'),
          tooltip: l10n.addMedication,
          child: const Icon(Icons.add_rounded),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: SearchBar(
                hintText: l10n.searchMedications,
                leading: const Icon(Icons.search_rounded),
                backgroundColor: WidgetStatePropertyAll(
                  Theme.of(context).colorScheme.surfaceContainerLow,
                ),
                elevation: const WidgetStatePropertyAll(0),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.outlineVariant,
                    ),
                  ),
                ),
                trailing: _searchQuery.isEmpty
                    ? null
                    : [
                        IconButton(
                          tooltip: l10n.cancel,
                          onPressed: () => setState(() => _searchQuery = ''),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                onChanged: (value) {
                  setState(() => _searchQuery = value.trim().toLowerCase());
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<MedicationBloc, MedicationState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    loading: () => const Center(
                      child: CircularProgressIndicator(),
                    ),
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
                      final filtered = medications.where((m) {
                        return m.name.toLowerCase().contains(_searchQuery);
                      }).toList();

                      if (filtered.isEmpty) {
                        final hasSearch = _searchQuery.isNotEmpty;
                        return _EmptyMedicationList(
                          title: hasSearch
                              ? l10n.noSearchResults
                              : l10n.noMedicationsYet,
                          subtitle: hasSearch ? null : l10n.addMedication,
                          onAdd: hasSearch
                              ? null
                              : () => context.push('/medications/add'),
                        );
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 96),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final medication = filtered[index];
                          return Column(
                            children: [
                              _MedicationRow(
                                medication: medication,
                                onOpen: () => context.push(
                                  '/medications/edit/${medication.id}',
                                ),
                                onDelete: () =>
                                    _confirmDelete(medication, l10n),
                                onEdit: () => context.push(
                                  '/medications/edit/${medication.id}',
                                ),
                                deleteLabel: l10n.deleteMedication,
                                editLabel: l10n.editMedication,
                              ),
                              if (index < filtered.length - 1)
                                const Divider(height: 1, indent: 68),
                            ],
                          );
                        },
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

class _MedicationRow extends StatelessWidget {
  const _MedicationRow({
    required this.medication,
    required this.onOpen,
    required this.onEdit,
    required this.onDelete,
    required this.deleteLabel,
    required this.editLabel,
  });

  final Medication medication;
  final VoidCallback onOpen;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final String deleteLabel;
  final String editLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
      minVerticalPadding: 16,
      onTap: onOpen,
      leading: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: colors.primaryContainer,
          borderRadius: const BorderRadiusDirectional.only(
            topStart: Radius.circular(20),
            topEnd: Radius.circular(14),
            bottomStart: Radius.circular(6),
            bottomEnd: Radius.circular(20),
          ),
        ),
        child: Icon(
          _medicationIcon(medication.form),
          size: 26,
          color: colors.onPrimaryContainer,
        ),
      ),
      title: Text(
        medication.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 5),
        child: Text(
          '${medication.doseAmount} ${medication.doseUnit} · '
          '${medication.strength} · ${medication.form}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ),
      trailing: PopupMenuButton<String>(
        tooltip: editLabel,
        onSelected: (action) {
          if (action == 'edit') onEdit();
          if (action == 'delete') onDelete();
        },
        itemBuilder: (context) => [
          PopupMenuItem(
            value: 'edit',
            child: Text(editLabel),
          ),
          PopupMenuItem(
            value: 'delete',
            child: Text(deleteLabel),
          ),
        ],
      ),
    );
  }

  IconData _medicationIcon(String form) {
    final normalized = form.toLowerCase();
    if (normalized.contains('syrup') ||
        normalized.contains('liquid') ||
        normalized.contains('شراب')) {
      return Icons.water_drop_outlined;
    }
    if (normalized.contains('injection') || normalized.contains('حقن')) {
      return Icons.vaccines_outlined;
    }
    if (normalized.contains('cream') || normalized.contains('كريم')) {
      return Icons.spa_outlined;
    }
    return Icons.medication_outlined;
  }
}

class _EmptyMedicationList extends StatelessWidget {
  const _EmptyMedicationList({
    required this.title,
    required this.subtitle,
    required this.onAdd,
  });

  final String title;
  final String? subtitle;
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.medication_outlined,
              size: 56,
              color: colors.primary,
            ),
            const SizedBox(height: 20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
            if (onAdd != null) ...[
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded),
                label: Text(subtitle!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
