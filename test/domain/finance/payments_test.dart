import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_direction.dart';
import 'package:agenda/domain/finance/debt/debt_payments.dart';
import 'package:agenda/domain/finance/payment/payment_record.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:test/test.dart';

final _at = DateTime(2026);

PaymentRecord _paid(int cents, {DateTime? on, DateTime? due}) =>
    PaymentRecord(amountCents: cents, date: on ?? _at, dueDate: due ?? _at);

Debt _debt({int cents = 1000, bool paid = false}) => Debt(
  id: 1,
  title: 'Loan',
  amountCents: cents,
  direction: DebtDirection.toPay,
  counterparty: 'Ana',
  dueDate: _at,
  isPaid: paid,
  createdAt: _at,
  updatedAt: _at,
);

RecurringPayment _bill(DateTime due, RecurringCycle cycle) => RecurringPayment(
  id: 1,
  title: 'Rent',
  amountCents: 1000,
  categoryId: 1,
  cycle: cycle,
  nextDueDate: due,
  isActive: true,
  createdAt: _at,
  updatedAt: _at,
);

/// The due dates after paying [bill] [times] times.
List<DateTime> _dues(RecurringPayment bill, int times) {
  final dues = <DateTime>[];
  var now = bill;
  for (var i = 0; i < times; i++) {
    now = now.withPayment(_paid(1000, due: now.nextDueDate));
    dues.add(now.nextDueDate);
  }
  return dues;
}

void main() {
  test('days late ignore the time of day', () {
    final late = _paid(1, on: DateTime(2026, 3, 4, 1), due: DateTime(2026, 3));
    final early = _paid(
      1,
      on: DateTime(2026, 2, 27, 23),
      due: DateTime(2026, 3),
    );
    expect(late.daysLate, 3);
    expect(early.daysLate, -2);
  });

  group('a debt', () {
    test('stays open until the payments cover it', () {
      final part = _debt().withPayments([_paid(400)]);
      expect(
        (part.isPaid, part.remainingCents, part.paidAt),
        (false, 600, null),
      );
      final day = DateTime(2026, 2, 3);
      final all = part.withPayments([...part.payments, _paid(600, on: day)]);
      expect((all.isPaid, all.remainingCents, all.paidAt), (true, 0, day));
    });

    test('paid above the amount has nothing left', () {
      expect(_debt().withPayments([_paid(5000)]).remainingCents, 0);
    });

    test('marked as paid before payments were kept has nothing left', () {
      expect(_debt(paid: true).remainingCents, 0);
    });

    test('opens again without its payments', () {
      final open = _debt(paid: true).withPayments(const []);
      expect((open.isPaid, open.remainingCents), (false, 1000));
    });
  });

  group('a recurring payment', () {
    test('on the 31st comes back to the 31st after short months', () {
      expect(_dues(_bill(DateTime(2026, 1, 31), RecurringCycle.monthly), 5), [
        DateTime(2026, 2, 28),
        DateTime(2026, 3, 31),
        DateTime(2026, 4, 30),
        DateTime(2026, 5, 31),
        DateTime(2026, 6, 30),
      ]);
    });

    test('on the 30th comes back to the 30th after February', () {
      expect(_dues(_bill(DateTime(2026, 1, 30), RecurringCycle.monthly), 2), [
        DateTime(2026, 2, 28),
        DateTime(2026, 3, 30),
      ]);
    });

    test('on 28 February stays on the 28th', () {
      expect(_dues(_bill(DateTime(2026, 2, 28), RecurringCycle.monthly), 2), [
        DateTime(2026, 3, 28),
        DateTime(2026, 4, 28),
      ]);
    });

    test('moves by its cycle', () {
      final due = DateTime(2026, 12, 25);
      for (final (cycle, next) in [
        (RecurringCycle.daily, DateTime(2026, 12, 26)),
        (RecurringCycle.weekly, DateTime(2027)),
        (RecurringCycle.biweekly, DateTime(2027, 1, 8)),
        (RecurringCycle.monthly, DateTime(2027, 1, 25)),
        (RecurringCycle.quarterly, DateTime(2027, 3, 25)),
        (RecurringCycle.yearly, DateTime(2027, 12, 25)),
      ]) {
        expect(_dues(_bill(due, cycle), 1), [next], reason: cycle.name);
      }
    });

    test('goes back only when the latest payment is taken back', () {
      final first = DateTime(2026, 1, 10);
      final bill = _bill(first, RecurringCycle.monthly);
      final once = bill.withPayment(_paid(1000, due: first));
      final twice = once.withPayment(_paid(1000, due: once.nextDueDate));
      expect(twice.withoutPayment(1).nextDueDate, DateTime(2026, 2, 10));
      expect(twice.withoutPayment(0).nextDueDate, DateTime(2026, 3, 10));
      expect(twice.withoutPayment(0).payments, hasLength(1));
    });
  });
}
