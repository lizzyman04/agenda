import 'dart:async';

import 'package:agenda/application/finance/debt/debt_cubit.dart';
import 'package:agenda/application/finance/debt/debt_state.dart';
import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_direction.dart';
import 'package:agenda/domain/finance/debt/debt_payments.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/payment_actions.dart';
import 'package:agenda/presentation/finance/payments/widgets/amount_block.dart';
import 'package:agenda/presentation/finance/payments/widgets/payment_history_list.dart';
import 'package:agenda/presentation/finance/screens/debt_form_screen.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

/// One debt: what is left, its payments and the button that records one.
class DebtDetailScreen extends StatelessWidget {
  const DebtDetailScreen({required this.debtId, super.key});

  final int debtId;

  void _edit(BuildContext context, Debt debt) => unawaited(
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => DebtFormScreen(debt: debt)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = context.watch<DebtCubit>().state;
    final debt =
        state is DebtLoaded
            ? state.debts.where((d) => d.id == debtId).firstOrNull
            : null;
    if (debt == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(l10n.errorLoadFailed)),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(debt.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.editButton,
            onPressed: () => _edit(context, debt),
          ),
        ],
      ),
      body: _body(context, l10n, debt),
      bottomNavigationBar:
          debt.isPaid
              ? null
              : SafeArea(
                minimum: const EdgeInsets.fromLTRB(14, 8, 14, 14),
                child: FilledButton(
                  onPressed: () => unawaited(payDebt(context, debt)),
                  child: Text(
                    debt.direction == DebtDirection.toPay
                        ? l10n.paymentRecord
                        : l10n.paymentRecordReceived,
                  ),
                ),
              ),
    );
  }

  Widget _body(BuildContext context, AppLocalizations l10n, Debt debt) {
    final locale = Localizations.localeOf(context);
    final colors = AgendaColors.of(context);
    final day = DateFormat.yMMMd(l10n.localeName);
    final settled = debt.amountCents - debt.remainingCents;
    String money(int cents) => shownAmount(context, cents, locale);
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 24),
      children: [
        AmountBlock(
          color:
              debt.direction == DebtDirection.toPay
                  ? colors.coral
                  : colors.mint,
          label: debt.isPaid ? l10n.debtPaid : l10n.debtLeft,
          amount: money(debt.isPaid ? debt.amountCents : debt.remainingCents),
          detail: l10n.debtPaidOf(money(settled), money(debt.amountCents)),
          progress: settled / debt.amountCents,
        ),
        const SizedBox(height: 10),
        DetailCard(
          children: [
            if (debt.counterparty.isNotEmpty)
              DetailRow(
                icon: Icons.person_outline,
                label: l10n.fieldCounterparty,
                value: debt.counterparty,
              ),
            DetailRow(
              icon: Icons.event_outlined,
              label: l10n.fieldDueDate,
              value: day.format(debt.dueDate),
            ),
            if (debt.paidAt case final paidAt?)
              DetailRow(
                icon: Icons.check,
                label: l10n.debtPaid,
                value: day.format(paidAt),
              ),
          ],
        ),
        PaymentHistoryList(
          payments: debt.payments,
          onRemove: (i) => unawaited(removeDebtPayment(context, debt.id, i)),
        ),
      ],
    );
  }
}
