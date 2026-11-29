import 'package:flutter/material.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class ShellScaffold extends StatelessWidget {
  const ShellScaffold({
    required this.currentIndex,
    required this.onTapTab,
    required this.child,
    this.isCaregiverMode = false,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onTapTab;
  final Widget child;
  final bool isCaregiverMode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isExpanded = MediaQuery.sizeOf(context).width >= 600;
    final destinations = isCaregiverMode
        ? [
            NavigationDestination(
              icon: const Icon(Icons.people_outline_rounded),
              selectedIcon: const Icon(Icons.people_rounded),
              label: l10n.monitoringTab,
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings_rounded),
              label: l10n.settings,
            ),
          ]
        : [
            NavigationDestination(
              icon: const Icon(Icons.today_outlined),
              selectedIcon: const Icon(Icons.today),
              label: l10n.today,
            ),
            NavigationDestination(
              icon: const Icon(Icons.calendar_month_outlined),
              selectedIcon: const Icon(Icons.calendar_month),
              label: l10n.appointments,
            ),
            NavigationDestination(
              icon: const Icon(Icons.medication_outlined),
              selectedIcon: const Icon(Icons.medication),
              label: l10n.medications,
            ),
            NavigationDestination(
              icon: const Icon(Icons.people_outline_rounded),
              selectedIcon: const Icon(Icons.people_rounded),
              label: l10n.caregivers,
            ),
          ];

    final safeIndex = currentIndex.clamp(0, destinations.length - 1);

    return Scaffold(
      body: isExpanded
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: safeIndex,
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
                Expanded(
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 960),
                      child: child,
                    ),
                  ),
                ),
              ],
            )
          : child,
      bottomNavigationBar: isExpanded
          ? null
          : NavigationBar(
              selectedIndex: safeIndex,
              onDestinationSelected: onTapTab,
              destinations: destinations,
            ),
    );
  }
}
