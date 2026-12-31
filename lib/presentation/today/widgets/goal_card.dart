import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/domain/finance/goal/goal_plan.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/notifications/quotes/goal_quotes.dart';
import 'package:agenda/domain/notifications/rules/day_math.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/goals/widgets/goal_plan_card.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// A goal with a close deadline, on Hoje: how far it is, how to get there and
/// a push. A tap opens the goal.
class GoalCard extends StatelessWidget {
  const GoalCard({
    required this.goal,
    required this.taggedCents,
    required this.plan,
    required this.today,
    required this.onTap,
    super.key,
  });

  final SavingsGoal goal;

  /// Sum of the transactions linked to the goal.
  final int taggedCents;
  final GoalPlan plan;
  final DateTime today;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final text = Theme.of(context).textTheme;
    final colors = AgendaColors.of(context);
    final ink = colors.onBlock;
    final progress = goal.progressPercent(taggedCents);
    final small = text.bodyMedium!.copyWith(color: ink);
    final stage = goalStage(progress: progress, daysLeft: plan.daysLeft);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Material(
        color: colors.coral,
        borderRadius: BorderRadius.circular(26),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '${goal.title} · ${l10n.goalDaysLeft(plan.daysLeft)}',
                  style: small,
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.amountOf(
                    shownAmount(
                      context,
                      goal.amountSavedCents(taggedCents),
                      locale,
                    ),
                    shownAmount(context, goal.targetAmountCents, locale),
                  ),
                  style: agendaNumbers(text.titleLarge!.copyWith(color: ink)),
                ),
                const SizedBox(height: 10),
                ExcludeSemantics(
                  child: LinearProgressIndicator(
                    value: progress.clamp(0, 1).toDouble(),
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                    color: ink,
                    backgroundColor: ink.withValues(alpha: 0.18),
                  ),
                ),
                const SizedBox(height: 10),
                Text(goalVerdict(context, plan), style: small),
                const SizedBox(height: 6),
                Text(
                  goalQuote(locale.languageCode, stage, epochDay(today)),
                  style: text.titleSmall?.copyWith(color: ink),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
