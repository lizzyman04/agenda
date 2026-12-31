import 'package:agenda/domain/finance/goal/goal_plan.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/notifications/quotes/goal_quotes.dart';
import 'package:flutter_test/flutter_test.dart';

final _now = DateTime(2026, 12, 31, 15);

SavingsGoal _goal(int id, {DateTime? deadline}) => SavingsGoal(
  id: id,
  title: 'g$id',
  targetAmountCents: 1000000,
  contributions: const [],
  isCompleted: false,
  deadline: deadline,
  createdAt: _now,
  updatedAt: _now,
);

RecurringPayment _entry(
  int id,
  int cents,
  DateTime next, {
  bool income = true,
  bool active = true,
  RecurringCycle cycle = RecurringCycle.monthly,
}) => RecurringPayment(
  id: id,
  title: 'e$id',
  amountCents: cents,
  isIncome: income,
  categoryId: 1,
  cycle: cycle,
  nextDueDate: next,
  isActive: active,
  createdAt: _now,
  updatedAt: _now,
);

void main() {
  final goal = _goal(1, deadline: DateTime(2027, 1, 10));

  test('counts what comes in and goes out up to the deadline itself', () {
    final plan =
        planGoal(goal, 0, [
          _entry(1, 500000, DateTime(2027, 1, 10)),
          _entry(2, 300000, DateTime(2027, 1, 5)),
          _entry(3, 900000, DateTime(2027, 1, 11)),
          _entry(4, 100000, DateTime(2027, 1, 2), income: false),
          _entry(5, 700000, DateTime(2027, 1, 3), active: false),
        ], _now)!;
    expect(plan.daysLeft, 10);
    expect(plan.incomes.map((m) => m.entry.id), [2, 1]);
    expect(plan.bills.map((m) => m.entry.id), [4]);
    expect(plan.freeCents, 700000);
    expect(plan.gapCents, 300000);
    expect(plan.gapPerDayCents, 30000);
  });

  test('a weekly income counts every time it comes', () {
    final plan =
        planGoal(goal, 0, [
          _entry(1, 1000, DateTime(2027), cycle: RecurringCycle.weekly),
        ], _now)!;
    expect(plan.incomes.single.cents, 2000);
  });

  test('a late entry counts once, not for every time it was missed', () {
    final plan =
        planGoal(goal, 0, [
          _entry(1, 1000, DateTime(2026, 9, 5), cycle: RecurringCycle.yearly),
        ], _now)!;
    expect(plan.incomes.single.cents, 1000);
  });

  test('nothing is missing when the income is enough', () {
    final plan =
        planGoal(goal, 600000, [
          _entry(1, 500000, DateTime(2027, 1, 5)),
        ], _now)!;
    expect(plan.leftCents, 400000);
    expect(plan.gapCents, 0);
  });

  test('bills above the income do not make the gap bigger than the rest', () {
    final plan =
        planGoal(goal, 0, [
          _entry(1, 500000, DateTime(2027, 1, 5), income: false),
        ], _now)!;
    expect(plan.gapCents, 1000000);
  });

  test('close goals: soonest first, without the reached and the far ones', () {
    final goals = [
      _goal(1, deadline: DateTime(2027, 1, 30)),
      _goal(2, deadline: DateTime(2027, 1, 31)),
      _goal(3, deadline: DateTime(2026, 12, 31)),
      _goal(4, deadline: DateTime(2026, 12, 30)),
      _goal(5, deadline: DateTime(2027, 1, 5)),
      _goal(6),
    ];
    expect(nearGoals(goals, {5: 1000000}, _now).map((g) => g.id), [3, 1]);
  });

  test('the push fits how far the goal is', () {
    GoalStage at(double p, int d) => goalStage(progress: p, daysLeft: d);
    expect(at(0, 20), GoalStage.start);
    expect(at(0.5, 20), GoalStage.middle);
    expect(at(0.5, 7), GoalStage.lastDays);
    expect(at(0.8, 2), GoalStage.close);
    for (final stage in GoalStage.values) {
      for (final code in ['pt', 'en']) {
        final five = {for (var i = 0; i < 5; i++) goalQuote(code, stage, i)};
        expect(five, hasLength(5));
      }
    }
  });
}
