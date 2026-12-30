import 'dart:async';

import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_state.dart';
import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/payment_actions.dart';
import 'package:agenda/presentation/finance/payments/widgets/amount_block.dart';
import 'package:agenda/presentation/finance/payments/widgets/payment_history_list.dart';
import 'package:agenda/presentation/finance/screens/recurring_payment_form_screen.dart';
import 'package:agenda/presentation/finance/widgets/recurring/cycle_name.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

/// One recurring bill or income: its next date, its history and the button
/// that says it was paid or received.
class RecurringDetailScreen extends StatelessWidget {
  const RecurringDetailScreen({required this.paymentId, super.key});

  final int paymentId;

  void _edit(BuildContext context, RecurringPayment payment) => unawaited(
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RecurringPaymentFormScreen(payment: payment),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = context.watch<RecurringPaymentCubit>().state;
    final payment =
        state is RecurringPaymentLoaded
            ? state.payments.where((p) => p.id == paymentId).firstOrNull
            : null;
    if (payment == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(l10n.errorLoadFailed)),
      );
    }
    final cycle = cycleName(l10n, payment.cycle);
    final locale = Localizations.localeOf(context);
    final remaining = payment.remainingCents;
    final open = remaining < payment.amountCents;
    final next = DateFormat.yMMMd(l10n.localeName).format(payment.nextDueDate);
    return Scaffold(
      appBar: AppBar(
        title: Text(payment.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.editButton,
            onPressed: () => _edit(context, payment),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(14, 4, 14, 24),
        children: [
          AmountBlock(
            color:
                payment.isIncome
                    ? AgendaColors.of(context).mint
                    : AgendaColors.of(context).sun,
            label:
                payment.isActive ? cycle : '${l10n.recurringPaused} · $cycle',
            amount: shownAmount(context, payment.amountCents, locale),
            detail: [
              '${payment.isIncome ? l10n.nextIncome : l10n.nextDue}: $next',
              if (open)
                l10n.restLeft(shownAmount(context, remaining, locale)),
            ].join(' · '),
          ),
          PaymentHistoryList(
            payments: payment.payments,
            isRecurring: true,
            onRemove:
                (i) =>
                    unawaited(removeRecurringPayment(context, payment.id, i)),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(14, 8, 14, 14),
        child: FilledButton(
          onPressed: () => unawaited(payRecurring(context, payment)),
          child: Text(
            payment.isIncome ? l10n.paymentIReceived : l10n.paymentIPaid,
          ),
        ),
      ),
    );
  }
}
