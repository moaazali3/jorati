import 'dart:async';

import 'package:flutter/material.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  List<Map<String, dynamic>> _inventories = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    unawaited(_loadInventories());
  }

  Future<void> _loadInventories() async {
    setState(() => _loading = true);
    final repo = getIt<MedicationRepository>();
    final result = await repo.getAllInventories();
    if (mounted) {
      result.fold(
        (_) => setState(() {
          _inventories = [];
          _loading = false;
        }),
        (list) => setState(() {
          _inventories = list;
          _loading = false;
        }),
      );
    }
  }

  Future<void> _showEditStockDialog(Map<String, dynamic> item) async {
    final l10n = AppLocalizations.of(context)!;
    final medId = item['medicationId'] as String;
    final name = item['medicationName'] as String;
    final unit = item['unit'] as String;
    final currentQty = (item['currentQuantity'] as double).toString();
    final threshold = (item['lowStockThreshold'] as double).toString();

    final stockController = TextEditingController(text: currentQty);
    final thresholdController = TextEditingController(text: threshold);

    final updated = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text('${l10n.editStock}: $name'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: stockController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.currentStock,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: thresholdController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.lowStockThreshold,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l10n.cancel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(l10n.saveMedication),
            ),
          ],
        );
      },
    );

    if ((updated ?? false) && mounted) {
      final newStock = double.tryParse(stockController.text.trim()) ?? 0;
      final newThresh = double.tryParse(thresholdController.text.trim()) ?? 5;
      final repo = getIt<MedicationRepository>();
      await repo.updateInventoryStock(medId, newStock, newThresh);
      await _loadInventories();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.currentStock}: $newStock $unit'),
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.inventoryAndStock),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _inventories.isEmpty
          ? Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 64,
                      color: colors.primary,
                    ),
                    SizedBox(height: 16),
                    Text(
                      l10n.noInventory,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      l10n.addMedication,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _inventories.length,
              itemBuilder: (context, index) {
                final item = _inventories[index];
                final name = item['medicationName'] as String;
                final currentQty = item['currentQuantity'] as double;
                final unit = item['unit'] as String;
                final threshold = item['lowStockThreshold'] as double;
                final isLow = currentQty <= threshold;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: isLow
                              ? colors.errorContainer
                              : colors.secondaryContainer,
                          child: Icon(
                            isLow ? Icons.warning : Icons.inventory_2,
                            color: isLow
                                ? colors.onErrorContainer
                                : colors.onSecondaryContainer,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${l10n.currentStock}: $currentQty $unit · ${l10n.lowStockThreshold}: $threshold',
                                style: TextStyle(
                                  color: isLow
                                      ? colors.error
                                      : colors.onSurface,
                                  fontWeight: isLow
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () => _showEditStockDialog(item),
                          child: Text(l10n.editStock),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
