import 'dart:async';

import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/due_actions.dart';
import 'package:agenda/presentation/finance/payments/payment_actions.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// Asks on Hoje whether [payment] came in or went out: yes in one tap,
/// another amount, or not yet.
class DueCard extends StatelessWidget {
  const DueCard({required this.payment, required this.today, super.key});

  final RecurringPayment payment;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final colors = AgendaColors.of(context);
    final ink = colors.onBlock;
    final income = payment.isIncome;
    final due = payment.nextDueDate;
    final late =
        DateTime.utc(today.year, today.month, today.day)
            .difference(DateTime.utc(due.year, due.month, due.day))
            .inDays;
    final when =
        late > 0
            ? l10n.paymentDaysLate(late)
            : (income ? l10n.dueIncomeToday : l10n.dueBillToday);
    final quiet = TextButton.styleFrom(
      foregroundColor: ink,
      minimumSize: const Size(48, 48),
    );
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 8),
      decoration: BoxDecoration(
        color: income ? colors.mint : colors.sun,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${payment.title} · $when',
            style: text.bodyMedium?.copyWith(color: ink),
          ),
          Text(
            shownAmount(
              context,
              payment.remainingCents,
              Localizations.localeOf(context),
            ),
            style: agendaNumbers(text.headlineSmall!.copyWith(color: ink)),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: ink,
                  foregroundColor: income ? colors.mint : colors.sun,
                  minimumSize: const Size(48, 48),
                ),
                onPressed: () => unawaited(confirmDue(context, payment)),
                child: Text(
                  income ? l10n.paymentIReceived : l10n.paymentIPaid,
                ),
              ),
              TextButton(
                style: quiet,
                onPressed: () => unawaited(payRecurring(context, payment)),
                child: Text(l10n.dueOtherAmount),
              ),
              TextButton(
                style: quiet,
                onPressed: () => unawaited(putOffDue(context, payment)),
                child: Text(l10n.dueNotYet),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
