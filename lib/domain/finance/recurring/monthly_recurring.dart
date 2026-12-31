import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';

/// What the recurring entries bring and cost in an average month.
typedef MonthlyRecurring = ({int incomeCents, int expenseCents});

/// The average month of the active [entries]; other cycles are converted, so
/// a yearly bill counts one twelfth. Paused entries do not count.
MonthlyRecurring monthlyRecurring(List<RecurringPayment> entries) {
  var income = 0;
  var expense = 0;
  for (final entry in entries) {
    if (!entry.isActive || entry.deletedAt != null) continue;
    final cents = (entry.amountCents * _timesAYear(entry.cycle) / 12).round();
    if (entry.isIncome) {
      income += cents;
    } else {
      expense += cents;
    }
  }
  return (incomeCents: income, expenseCents: expense);
}

int _timesAYear(RecurringCycle cycle) => switch (cycle) {
  RecurringCycle.daily => 365,
  RecurringCycle.weekly => 52,
  RecurringCycle.biweekly => 26,
  RecurringCycle.monthly => 12,
  RecurringCycle.quarterly => 4,
  RecurringCycle.yearly => 1,
};
