import 'package:agenda/domain/finance/payment/payment_record.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/notifications/planning/effective_due_date.dart';

/// How many past due dates are looked at to find the usual day of the month.
const int _anchorLookback = 4;

/// Moving a recurring payment from one due date to the next.
extension RecurringPayments on RecurringPayment {
  /// What is still open this time, after the parts already paid.
  int get remainingCents {
    var left = amountCents;
    for (final part in payments.reversed.takeWhile((p) => p.isPartial)) {
      left -= part.amountCents;
    }
    return left < 0 ? 0 : left;
  }

  /// Whether to ask now if it was paid: due by the day of [now], from its
  /// first minute, and not put off.
  bool asksAt(DateTime now) =>
      isDueBy(now) && !(askAgainAt?.isAfter(now) ?? false);

  /// Whether it is active and due by the end of the day of [now].
  bool isDueBy(DateTime now) =>
      isActive &&
      nextDueDate.isBefore(DateTime(now.year, now.month, now.day + 1));

  /// This one with [record] added and the next due date one cycle ahead.
  RecurringPayment withPayment(PaymentRecord record) => copyWith(
    payments: [...payments, record],
    nextDueDate: record.isPartial ? nextDueDate : _dateAfter(nextDueDate),
    askAgainAt: null,
  );

  /// Without the payment at [index]. Taking back the latest one makes its due
  /// date the next again.
  RecurringPayment withoutPayment(int index) => copyWith(
    payments: [...payments]..removeAt(index),
    nextDueDate:
        index == payments.length - 1 && !payments[index].isPartial
            ? payments[index].dueDate
            : nextDueDate,
  );

  // A payment due on the 31st falls on the 28th in February. The day comes
  // back from earlier due dates, or it would stay on the 28th for good.
  DateTime _dateAfter(DateTime due) {
    final next = paymentOccurrence(due, cycle, 1);
    final byMonth = switch (cycle) {
      RecurringCycle.monthly ||
      RecurringCycle.quarterly ||
      RecurringCycle.yearly => true,
      _ => false,
    };
    final monthEnd = DateTime(due.year, due.month, due.day + 1).day == 1;
    if (!byMonth || !monthEnd) return next;
    final recent = payments.reversed.take(_anchorLookback);
    final day = recent.fold(
      due.day,
      (max, p) => p.dueDate.day > max ? p.dueDate.day : max,
    );
    final last = DateTime(next.year, next.month + 1, 0).day;
    return DateTime(next.year, next.month, day > last ? last : day);
  }
}
