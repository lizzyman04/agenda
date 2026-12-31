import 'dart:async';

import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/goals/screens/goal_list_screen.dart';
import 'package:agenda/presentation/finance/screens/budget_overview_screen.dart';
import 'package:agenda/presentation/finance/screens/debt_list_screen.dart';
import 'package:agenda/presentation/finance/screens/recurring_payment_screen.dart';
import 'package:agenda/presentation/finance/screens/transaction_list_screen.dart';
import 'package:agenda/presentation/finance/wallets/screens/wallet_list_screen.dart';
import 'package:flutter/material.dart';

/// The finance lists that open from the overview.
enum FinanceSection {
  transactions(Icons.swap_vert),
  wallets(Icons.account_balance_wallet_outlined),
  budgets(Icons.pie_chart_outline),
  goals(Icons.flag_outlined),
  debts(Icons.handshake_outlined),
  recurring(Icons.repeat);

  const FinanceSection(this.icon);

  final IconData icon;

  String title(AppLocalizations l10n) => switch (this) {
    transactions => l10n.transactionsTabLabel,
    wallets => l10n.wallets,
    budgets => l10n.budgetsTabLabel,
    goals => l10n.goalsTabLabel,
    debts => l10n.debtsTabLabel,
    recurring => l10n.recurringTabLabel,
  };
}

/// One finance list as a page with a title and a way back.
///
/// The finance cubits are provided above `MaterialApp`, so the pushed page
/// uses the same instances as the overview.
class FinanceSectionScreen extends StatelessWidget {
  const FinanceSectionScreen(this.section, {super.key});

  final FinanceSection section;

  /// Pushes [section] on [navigator].
  static void open(NavigatorState navigator, FinanceSection section) =>
      unawaited(
        navigator.push(
          MaterialPageRoute<void>(
            builder: (_) => FinanceSectionScreen(section),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(section.title(AppLocalizations.of(context)))),
    body: switch (section) {
      FinanceSection.transactions => const TransactionListScreen(),
      FinanceSection.wallets => const WalletListScreen(),
      FinanceSection.budgets => const BudgetOverviewScreen(),
      FinanceSection.goals => const GoalListScreen(),
      FinanceSection.debts => const DebtListScreen(),
      FinanceSection.recurring => const RecurringPaymentScreen(),
    },
  );
}
