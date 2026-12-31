import 'package:agenda/domain/finance/goal/savings_goal.dart';

/// All goals together: how much is saved, out of how much, and how many are
/// reached.
typedef GoalsProgress = ({int savedCents, int targetCents, int reached});

/// Adds up [goals], with the linked transactions of each in [taggedCents].
///
/// A goal counts up to its target: what is saved beyond it does not hide what
/// another goal still needs.
GoalsProgress goalsProgress(
  List<SavingsGoal> goals,
  Map<int, int> taggedCents,
) {
  var saved = 0;
  var target = 0;
  var reached = 0;
  for (final goal in goals) {
    final left = goal.leftCents(taggedCents[goal.id] ?? 0);
    saved += goal.targetAmountCents - left;
    target += goal.targetAmountCents;
    if (left == 0) reached++;
  }
  return (savedCents: saved, targetCents: target, reached: reached);
}

/// What a goal still asks for.
extension GoalPace on SavingsGoal {
  /// Still to save, never below zero.
  int leftCents(int taggedTransactionsCents) {
    final left = targetAmountCents - amountSavedCents(taggedTransactionsCents);
    return left.clamp(0, targetAmountCents);
  }

  /// How much to save each month to get there by the deadline. Null without a
  /// deadline, after it, or when nothing is left.
  int? monthlyCents(int taggedTransactionsCents, DateTime now) {
    final due = deadline;
    final left = leftCents(taggedTransactionsCents);
    if (due == null || left == 0) return null;
    if (due.isBefore(DateTime(now.year, now.month, now.day))) return null;
    final months =
        (due.year - now.year) * 12 +
        due.month -
        now.month +
        (due.day > now.day ? 1 : 0);
    return (left / (months < 1 ? 1 : months)).ceil();
  }
}
