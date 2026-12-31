import 'package:agenda/domain/finance/goal/goals_progress.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:agenda/domain/notifications/planning/effective_due_date.dart';
import 'package:agenda/domain/notifications/rules/day_math.dart';

/// How many days ahead a deadline counts as close.
const int nearGoalDays = 30;

/// What one recurring entry brings or costs until the deadline, and the day
/// it first does.
typedef GoalMoney = ({RecurringPayment entry, DateTime date, int cents});

/// The way to a goal: what is left, and what comes in and goes out before
/// its deadline.
final class GoalPlan {
  const GoalPlan({
    required this.leftCents,
    required this.daysLeft,
    required this.incomes,
    required this.bills,
  });

  final int leftCents;

  /// Zero on the last day.
  final int daysLeft;

  /// Soonest first.
  final List<GoalMoney> incomes;
  final List<GoalMoney> bills;

  /// What recurring income leaves for the goal once the bills are paid.
  int get freeCents {
    final free = _sum(incomes) - _sum(bills);
    return free < 0 ? 0 : free;
  }

  /// What has to come from somewhere else.
  int get gapCents => leftCents > freeCents ? leftCents - freeCents : 0;

  /// [gapCents] spread over the days to go.
  int get gapPerDayCents => (gapCents / (daysLeft < 1 ? 1 : daysLeft)).ceil();

  static int _sum(List<GoalMoney> money) =>
      money.fold(0, (sum, m) => sum + m.cents);
}

/// The plan for [goal] at [now], or null when it has no deadline, the
/// deadline is over or the goal is reached.
GoalPlan? planGoal(
  SavingsGoal goal,
  int taggedTransactionsCents,
  List<RecurringPayment> entries,
  DateTime now,
) {
  final deadline = goal.deadline;
  final left = goal.leftCents(taggedTransactionsCents);
  if (deadline == null || left == 0) return null;
  final days = epochDay(deadline) - epochDay(now);
  if (days < 0) return null;
  final money = [
    for (final entry in entries)
      if (entry.isActive && entry.deletedAt == null)
        if (_until(entry, deadline, now) case final money?) money,
  ]..sort((a, b) => a.date.compareTo(b.date));
  return GoalPlan(
    leftCents: left,
    daysLeft: days,
    incomes: [
      for (final m in money)
        if (m.entry.isIncome) m,
    ],
    bills: [
      for (final m in money)
        if (!m.entry.isIncome) m,
    ],
  );
}

/// The goals to put in view: not reached, with at most [nearGoalDays] to go,
/// closest first.
List<SavingsGoal> nearGoals(
  List<SavingsGoal> goals,
  Map<int, int> taggedCents,
  DateTime now,
) => [
  for (final goal in goals)
    if (planGoal(goal, taggedCents[goal.id] ?? 0, const [], now)
        case final plan? when plan.daysLeft <= nearGoalDays)
      goal,
]..sort((a, b) => a.deadline!.compareTo(b.deadline!));

// The open time counts even when late, like in the estimate of the month;
// other missed times do not.
GoalMoney? _until(RecurringPayment entry, DateTime deadline, DateTime now) {
  final last = epochDay(deadline);
  final today = epochDay(now);
  DateTime? first;
  var cents = 0;
  for (var k = 0; k < maxPaymentSteps; k++) {
    final due = paymentOccurrence(entry.nextDueDate, entry.cycle, k);
    if (epochDay(due) > last) break;
    if (k > 0 && epochDay(due) < today) continue;
    first ??= due;
    cents += k == 0 ? entry.remainingCents : entry.amountCents;
  }
  return first == null ? null : (entry: entry, date: first, cents: cents);
}
