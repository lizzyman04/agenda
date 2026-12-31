import 'package:agenda/domain/finance/recurring/monthly_recurring.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:flutter_test/flutter_test.dart';

RecurringPayment _entry(
  int cents, {
  bool income = false,
  RecurringCycle cycle = RecurringCycle.monthly,
  bool active = true,
  DateTime? deletedAt,
}) => RecurringPayment(
  id: 1,
  title: 'x',
  amountCents: cents,
  isIncome: income,
  categoryId: 1,
  cycle: cycle,
  nextDueDate: DateTime(2027, 1, 12),
  isActive: active,
  deletedAt: deletedAt,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

void main() {
  test('adds income and expenses apart', () {
    expect(
      monthlyRecurring([
        _entry(200000, income: true),
        _entry(200000, income: true),
        _entry(135000),
      ]),
      (incomeCents: 400000, expenseCents: 135000),
    );
  });

  test('leaves out paused and deleted entries', () {
    expect(
      monthlyRecurring([
        _entry(100, active: false),
        _entry(100, deletedAt: DateTime(2026)),
      ]),
      (incomeCents: 0, expenseCents: 0),
    );
  });

  test('converts every cycle to an average month', () {
    int month(RecurringCycle cycle) =>
        monthlyRecurring([_entry(12000, cycle: cycle)]).expenseCents;
    expect(month(RecurringCycle.daily), 365000);
    expect(month(RecurringCycle.weekly), 52000);
    expect(month(RecurringCycle.biweekly), 26000);
    expect(month(RecurringCycle.monthly), 12000);
    expect(month(RecurringCycle.quarterly), 4000);
    expect(month(RecurringCycle.yearly), 1000);
  });
}
