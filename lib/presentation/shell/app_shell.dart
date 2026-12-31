import 'dart:async';

import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/screens/finance_overview_screen.dart';
import 'package:agenda/presentation/finance/screens/transaction_form_screen.dart';
import 'package:agenda/presentation/notifications/routing/notification_tap_listener.dart';
import 'package:agenda/presentation/notifications/widgets/auto_start_gate.dart';
import 'package:agenda/presentation/onboarding/intro/feature_intro_gate.dart';
import 'package:agenda/presentation/shell/shell_nav_bar.dart';
import 'package:agenda/presentation/shell/shell_navigation.dart';
import 'package:agenda/presentation/tasks/screens/tasks_screen.dart';
import 'package:agenda/presentation/tasks/task_routes.dart';
import 'package:agenda/presentation/today/screens/today_screen.dart';
import 'package:agenda/presentation/today/widgets/quote/daily_quote_gate.dart';
import 'package:flutter/material.dart';

/// Bottom-navigation shell holding the three tabs: Hoje, Tarefas, Finanças.
///
/// The selected tab lives in [appTab] so a notification tap can change it.
/// Must sit below the app `Navigator` and the task cubit providers, which is
/// where `AgendaApp` mounts it. System back returns to Hoje before leaving
/// the app.
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  static const List<Widget> _screens = [
    TodayScreen(),
    TasksScreen(),
    FinanceOverviewScreen(),
  ];

  void _add(BuildContext context, AppTab tab) {
    switch (tab) {
      case AppTab.today:
        openTaskForm(context, draft: todayDraft());
      case AppTab.tasks:
        openTaskForm(context);
      case AppTab.finance:
        unawaited(
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const TransactionFormScreen(),
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return NotificationTapListener(
      child: AutoStartGate(
        child: DailyQuoteGate(
          child: FeatureIntroGate(
            child: ValueListenableBuilder<AppTab>(
              valueListenable: appTab,
              builder:
                  (context, tab, _) => PopScope(
                    canPop: tab == AppTab.today,
                    onPopInvokedWithResult: (didPop, _) {
                      if (!didPop) appTab.value = AppTab.today;
                    },
                    child: Scaffold(
                      body: IndexedStack(index: tab.index, children: _screens),
                      bottomNavigationBar: Semantics(
                        container: true,
                        label: AppLocalizations.of(context).navLabel,
                        child: ShellNavBar(
                          selected: tab,
                          onSelected: (next) => appTab.value = next,
                          onAdd: () => _add(context, tab),
                        ),
                      ),
                    ),
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
