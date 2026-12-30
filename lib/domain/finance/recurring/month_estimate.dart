import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:agenda/domain/notifications/planning/effective_due_date.dart';

/// What is still to come in and go out until the end of a month.
typedef MonthEstimate = ({int incomingCents, int outgoingCents});

/// The rest of the month of [now], from the active [entries].
///
/// What was already paid is in the balance and does not count again. The open
/// time counts even when it is late; other times missed before this month do
/// not, or a forgotten entry would add up for ever.
MonthEstimate estimateMonth(List<RecurringPayment> entries, DateTime now) {
  final start = DateTime(now.year, now.month);
  final end = DateTime(now.year, now.month + 1);
  var incoming = 0;
  var outgoing = 0;
  for (final entry in entries) {
    if (!entry.isActive || entry.deletedAt != null) continue;
    var cents = 0;
    for (var k = 0; k < maxPaymentSteps; k++) {
      final due = paymentOccurrence(entry.nextDueDate, entry.cycle, k);
      if (!due.isBefore(end)) break;
      if (k == 0) {
        cents += entry.remainingCents;
      } else if (!due.isBefore(start)) {
        cents += entry.amountCents;
      }
    }
    if (entry.isIncome) {
      incoming += cents;
    } else {
      outgoing += cents;
    }
  }
  return (incomingCents: incoming, outgoingCents: outgoing);
}
