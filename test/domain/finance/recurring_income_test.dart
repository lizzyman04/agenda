import 'package:agenda/domain/finance/payment/payment_period.dart';
import 'package:agenda/domain/finance/payment/payment_record.dart';
import 'package:agenda/domain/finance/recurring/ask_later.dart';
import 'package:agenda/domain/finance/recurring/month_estimate.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:flutter_test/flutter_test.dart';

RecurringPayment _entry(
  int cents,
  DateTime due, {
  bool income = true,
  bool active = true,
  RecurringCycle cycle = RecurringCycle.monthly,
}) => RecurringPayment(
  id: 1,
  title: 'x',
  amountCents: cents,
  isIncome: income,
  categoryId: 1,
  cycle: cycle,
  nextDueDate: due,
  isActive: active,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

PaymentRecord _paid(
  int cents,
  DateTime due, {
  bool partial = false,
  int expected = 200000,
}) => PaymentRecord(
  amountCents: cents,
  date: due,
  dueDate: due,
  expectedCents: expected,
  isPartial: partial,
);

void main() {
  final due = DateTime(2027, 1, 23);

  group('paid in parts', () {
    test('a pending rest keeps the date open and the next part closes it', () {
      final half = _entry(200000, due).withPayment(
        _paid(150000, due, partial: true),
      );
      expect((half.remainingCents, half.nextDueDate), (50000, due));

      final done = half.withPayment(_paid(50000, due));
      expect(done.nextDueDate, DateTime(2027, 2, 23));
      expect(done.remainingCents, 200000);
      expect(done.withoutPayment(1).nextDueDate, due);
      expect(done.withoutPayment(1).remainingCents, 50000);
    });

    test('a forgiven rest moves on to the next month', () {
      final entry = _entry(200000, due).withPayment(_paid(150000, due));
      expect(entry.nextDueDate, DateTime(2027, 2, 23));
      expect(paymentPeriods(entry.payments).single.forgivenCents, 50000);
    });

    test('taking back a part does not move the date', () {
      final entry = _entry(200000, due).withPayment(
        _paid(150000, due, partial: true),
      );
      expect(entry.withoutPayment(0).nextDueDate, due);
      expect(entry.withoutPayment(0).remainingCents, 200000);
    });
  });

  test('paid ahead, the next date is the month after', () {
    final early = PaymentRecord(
      amountCents: 200000,
      date: DateTime(2027, 1, 15),
      dueDate: due,
    );
    final entry = _entry(200000, due).withPayment(early);
    expect(early.daysLate, -8);
    expect(entry.nextDueDate, DateTime(2027, 2, 23));
  });

  test('the history groups the parts and says how much it changed', () {
    final periods = paymentPeriods([
      _paid(200000, due),
      _paid(100000, DateTime(2027, 2, 23), partial: true),
      _paid(130000, DateTime(2027, 2, 23)),
      _paid(50000, DateTime(2027, 3, 23), partial: true),
    ]);
    expect([for (final p in periods) p.paidCents], [200000, 230000, 50000]);
    expect([for (final p in periods) p.changeCents], [null, 30000, null]);
    expect([for (final p in periods) p.isOpen], [false, false, true]);
    expect([for (final p in periods) p.forgivenCents], [0, 0, 0]);
  });

  group('asking', () {
    test('starts at the first minute of the day and can wait', () {
      final entry = _entry(200000, due);
      expect(entry.asksAt(DateTime(2027, 1, 22, 23, 59)), isFalse);
      expect(entry.asksAt(due), isTrue);

      final nine = DateTime(2027, 1, 23, 9);
      final later = entry.copyWith(askAgainAt: askLater(nine));
      expect(later.asksAt(nine), isFalse);
      expect(later.isDueBy(nine), isTrue);
      expect(later.asksAt(DateTime(2027, 1, 23, 13)), isTrue);
      expect(later.withPayment(_paid(200000, due)).askAgainAt, isNull);
    });

    test('late in the evening it waits for the next day', () {
      expect(askLater(DateTime(2027, 1, 23, 21)), DateTime(2027, 1, 24));
    });
  });

  group('the estimate of the month', () {
    final entries = [
      _entry(135000, DateTime(2027, 1, 12), income: false),
      _entry(200000, DateTime(2027, 1, 23)),
      _entry(200000, DateTime(2027, 1, 25)),
    ];

    test('is what comes in and goes out until its end', () {
      expect(
        estimateMonth(entries, DateTime(2027)),
        (incomingCents: 400000, outgoingCents: 135000),
      );
    });

    test('does not count again what was paid, only the rest', () {
      final paid = [
        entries[0].withPayment(_paid(135000, entries[0].nextDueDate)),
        entries[1].withPayment(
          _paid(150000, entries[1].nextDueDate, partial: true),
        ),
        entries[2],
      ];
      expect(
        estimateMonth(paid, DateTime(2027, 1, 24)),
        (incomingCents: 250000, outgoingCents: 0),
      );
    });

    test('counts every week, and leaves out what is paused', () {
      final weekly = _entry(
        1000,
        DateTime(2027, 1, 4),
        cycle: RecurringCycle.weekly,
      );
      expect(estimateMonth([weekly], DateTime(2027)).incomingCents, 4000);
      expect(
        estimateMonth([
          _entry(1000, DateTime(2027, 1, 4), active: false),
        ], DateTime(2027)).incomingCents,
        0,
      );
    });

    test('an entry forgotten for a year does not add up for ever', () {
      final old = _entry(1000, DateTime(2026, 1, 5));
      expect(estimateMonth([old], DateTime(2027, 1, 10)).incomingCents, 2000);
    });
  });
}
