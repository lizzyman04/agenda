import 'package:agenda/domain/finance/recurring/monthly_recurring.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/summary_hero.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// Monthly recurring income (MRR), monthly recurring expenses and what is
/// left between them.
class RecurringSummary extends StatelessWidget {
  const RecurringSummary({required this.payments, super.key});

  final List<RecurringPayment> payments;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final (:incomeCents, :expenseCents) = monthlyRecurring(payments);
    String money(int cents) => shownAmount(context, cents, locale);
    return SummaryHero(
      label: l10n.recurringIncomeMonthly,
      amount: money(incomeCents),
      lines: [
        (l10n.recurringExpenseMonthly, money(expenseCents)),
        (l10n.recurringMonthlyNet, money(incomeCents - expenseCents)),
      ],
      note: l10n.recurringMonthlyNote,
    );
  }
}
