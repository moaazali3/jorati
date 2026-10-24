import 'package:flutter/material.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class ShellScaffold extends StatelessWidget {
  const ShellScaffold({
    required this.currentIndex,
    required this.onTapTab,
    required this.child,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onTapTab;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isExpanded = MediaQuery.sizeOf(context).width >= 600;
    final destinations = [
      NavigationDestination(
        icon: const Icon(Icons.today_outlined),
        selectedIcon: const Icon(Icons.today),
        label: l10n.today,
      ),
      NavigationDestination(
        icon: const Icon(Icons.medication_outlined),
        selectedIcon: const Icon(Icons.medication),
        label: l10n.medications,
      ),
      NavigationDestination(
        icon: const Icon(Icons.inventory_2_outlined),
        selectedIcon: const Icon(Icons.inventory_2),
        label: l10n.inventory,
      ),
      NavigationDestination(
        icon: const Icon(Icons.settings_outlined),
        selectedIcon: const Icon(Icons.settings),
        label: l10n.settings,
      ),
    ];

    return Scaffold(
      body: isExpanded
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: currentIndex,
                  onDestinationSelected: onTapTab,
                  labelType: NavigationRailLabelType.all,
                  destinations: destinations
                      .map(
                        (destination) => NavigationRailDestination(
                          icon: destination.icon,
                          selectedIcon: destination.selectedIcon,
                          label: Text(destination.label),
                        ),
                      )
                      .toList(),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: child),
              ],
            )
          : child,
      bottomNavigationBar: isExpanded
          ? null
          : NavigationBar(
              selectedIndex: currentIndex,
              onDestinationSelected: onTapTab,
              destinations: destinations,
            ),
    );
  }
}
