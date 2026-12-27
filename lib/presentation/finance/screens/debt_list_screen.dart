import 'dart:async';

import 'package:agenda/application/finance/debt/debt_cubit.dart';
import 'package:agenda/application/finance/debt/debt_state.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_direction.dart';
import 'package:agenda/domain/finance/debt/debt_payments.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/screens/debt_detail_screen.dart';
import 'package:agenda/presentation/finance/screens/debt_form_screen.dart';
import 'package:agenda/presentation/finance/widgets/debt/debt_card.dart';
import 'package:agenda/presentation/finance/widgets/debt/debt_totals.dart';
import 'package:agenda/presentation/finance/widgets/finance_empty_state.dart';
import 'package:agenda/presentation/finance/widgets/finance_list.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Debts to pay, to receive and paid, with what is still open on top. A swipe
/// deletes, with undo.
class DebtListScreen extends StatefulWidget {
  const DebtListScreen({super.key});

  @override
  State<DebtListScreen> createState() => _DebtListScreenState();
}

class _DebtListScreenState extends State<DebtListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DebtCubit>().start();
  }

  // DebtCubit is provided above MaterialApp, so the pushed route inherits it.
  void _open(Widget page) => unawaited(
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page)),
  );

  void _openForm() => _open(const DebtFormScreen());

  void _handleDelete(BuildContext context, Debt debt) {
    // Read before the row goes away: the undo outlives its context.
    final cubit = context.read<DebtCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    unawaited(cubit.softDelete(debt.id));
    offerUndo(
      messenger,
      l10n,
      l10n.debtDeleted,
      () => cubit.restoreDebt(debt.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);

    return BlocBuilder<DebtCubit, DebtState>(
      builder: (context, state) {
        return switch (state) {
          DebtInitial() || DebtLoading() =>
            const Center(child: CircularProgressIndicator()),
          DebtError() =>
            Center(child: Text(l10n.errorLoadFailed)),
          DebtLoaded(:final debts) when debts.isEmpty =>
            FinanceEmptyState(
              icon: Icons.handshake_outlined,
              heading: l10n.emptyDebts,
              body: l10n.emptyDebtsBody,
              ctaLabel: l10n.addDebt,
              onCta: _openForm,
            ),
          DebtLoaded(:final debts) => _buildList(debts, l10n, locale),
        };
      },
    );
  }

  Widget _buildList(List<Debt> debts, AppLocalizations l10n, Locale locale) {
    List<Debt> open(DebtDirection direction) => [
      for (final debt in debts)
        if (!debt.isPaid && debt.direction == direction) debt,
    ];
    int total(List<Debt> list) =>
        list.fold(0, (sum, d) => sum + d.remainingCents);
    final toPay = open(DebtDirection.toPay);
    final toReceive = open(DebtDirection.toReceive);
    return FinanceList(
      addLabel: l10n.addDebt,
      onAdd: _openForm,
      children: [
        DebtTotals(
          toPayCents: total(toPay),
          toReceiveCents: total(toReceive),
        ),
        for (final (title, list) in [
          (l10n.toPay, toPay),
          (l10n.toReceive, toReceive),
          (l10n.debtsPaid, debts.where((d) => d.isPaid).toList()),
        ])
          if (list.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TaskGroupTitle(title),
                DetailCard(
                  children: [
                    for (final debt in list)
                      DebtCard(
                        debt: debt,
                        locale: locale,
                        onTap: () => _open(DebtDetailScreen(debtId: debt.id)),
                        onTogglePaid:
                            () => unawaited(
                              context.read<DebtCubit>().togglePaid(debt.id),
                            ),
                        onDelete: () => _handleDelete(context, debt),
                      ),
                  ],
                ),
              ],
            ),
      ],
    );
  }
}
