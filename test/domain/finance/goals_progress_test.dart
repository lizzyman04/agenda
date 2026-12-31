import 'package:agenda/domain/finance/goal/goals_progress.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:flutter_test/flutter_test.dart';

SavingsGoal _goal(int id, int target, {DateTime? deadline}) => SavingsGoal(
  id: id,
  title: 'g$id',
  targetAmountCents: target,
  contributions: const [],
  isCompleted: false,
  deadline: deadline,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

void main() {
  final now = DateTime(2026, 12, 31, 15);

  test('money beyond one target does not hide what another needs', () {
    expect(
      goalsProgress([_goal(1, 1000), _goal(2, 3000)], {1: 5000, 2: 500}),
      (savedCents: 1500, targetCents: 4000, reached: 1),
    );
  });

  test('the monthly pace splits what is left over the months to go', () {
    final goal = _goal(1, 1000, deadline: DateTime(2027, 3, 31));
    expect(goal.monthlyCents(100, now), 300);
    // Rounded up, or the last month would fall short.
    expect(goal.monthlyCents(0, now), 334);
  });

  test('a deadline this month asks for all of it', () {
    expect(
      _goal(1, 1000, deadline: DateTime(2026, 12, 31)).monthlyCents(0, now),
      1000,
    );
  });

  test('no pace without a deadline, after it or once reached', () {
    expect(_goal(1, 1000).monthlyCents(0, now), isNull);
    expect(
      _goal(1, 1000, deadline: DateTime(2026, 12, 30)).monthlyCents(0, now),
      isNull,
    );
    expect(
      _goal(1, 1000, deadline: DateTime(2027, 3)).monthlyCents(1000, now),
      isNull,
    );
  });
}
