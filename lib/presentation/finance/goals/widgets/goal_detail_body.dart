import 'package:agenda/domain/finance/goal/goal_plan.dart';
import 'package:agenda/domain/finance/goal/goals_progress.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/goals/widgets/contribution_history_list.dart';
import 'package:agenda/presentation/finance/goals/widgets/goal_plan_card.dart';
import 'package:agenda/presentation/finance/goals/widgets/goal_progress_card.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The page of one goal: progress, date, what is left and contributions.
class GoalDetailBody extends StatelessWidget {
  const GoalDetailBody({
    required this.goal,
    required this.taggedTransactionsCents,
    this.payments = const [],
    this.tagged = const [],
    super.key,
  });

  final SavingsGoal goal;
  final int taggedTransactionsCents;

  /// The recurring entries that can help to reach it.
  final List<RecurringPayment> payments;

  /// The transactions linked to the goal.
  final List<Transaction> tagged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final deadline = goal.deadline;
    final left = goal.leftCents(taggedTransactionsCents);
    final now = DateTime.now();
    final pace = goal.monthlyCents(taggedTransactionsCents, now);
    final plan = planGoal(goal, taggedTransactionsCents, payments, now);
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 24),
      children: [
        GoalProgressCard(
          goal: goal,
          taggedTransactionsCents: taggedTransactionsCents,
          locale: locale,
          large: true,
        ),
        const SizedBox(height: 10),
        DetailCard(
          children: [
            DetailRow(
              icon: Icons.event_outlined,
              label: l10n.fieldDueDate,
              value:
                  deadline == null
                      ? l10n.noDueDate
                      : DateFormat.yMMMd(l10n.localeName).format(deadline),
            ),
            DetailRow(
              icon: Icons.flag_outlined,
              label: l10n.goalLeft,
              value: shownAmount(context, left, locale),
            ),
            if (pace != null)
              DetailRow(
                icon: Icons.savings_outlined,
                label: l10n.goalsMonthlyPace,
                value: shownAmount(context, pace, locale),
              ),
          ],
        ),
        if (plan != null) GoalPlanCard(plan: plan),
        ContributionHistoryList(
          contributions: goal.contributions,
          tagged: tagged,
          locale: locale,
        ),
      ],
    );
  }
}
