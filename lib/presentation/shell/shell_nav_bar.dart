import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shell/shell_navigation.dart';
import 'package:flutter/material.dart';

/// The three tabs and, at the end, the add button of the current one.
class ShellNavBar extends StatelessWidget {
  const ShellNavBar({
    required this.selected,
    required this.onSelected,
    required this.onAdd,
    super.key,
  });

  final AppTab selected;
  final ValueChanged<AppTab> onSelected;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = Theme.of(context).colorScheme.surfaceContainer;
    return Material(
      color: color,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: NavigationBar(
                backgroundColor: color,
                elevation: 0,
                height: 72,
                selectedIndex: selected.index,
                onDestinationSelected: (i) => onSelected(AppTab.values[i]),
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.wb_sunny_outlined),
                    selectedIcon: const Icon(Icons.wb_sunny),
                    label: l10n.navToday,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.checklist),
                    label: l10n.navTasks,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.account_balance_wallet_outlined),
                    selectedIcon: const Icon(Icons.account_balance_wallet),
                    label: l10n.financeTabLabel,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: FloatingActionButton(
                heroTag: null,
                tooltip:
                    selected == AppTab.finance
                        ? l10n.addTransaction
                        : l10n.navAddTask,
                onPressed: onAdd,
                child: const Icon(Icons.add),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
