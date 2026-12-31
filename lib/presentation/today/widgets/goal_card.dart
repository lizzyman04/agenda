import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/domain/finance/goal/goal_plan.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// A goal with a close deadline, on the dark strip of Hoje under the balance:
/// the days to go, a bar and what is left. A tap opens the goal.
class GoalCard extends StatelessWidget {
  const GoalCard({
    required this.goal,
    required this.taggedCents,
    required this.plan,
    required this.ink,
    required this.onTap,
    super.key,
  });

  final SavingsGoal goal;

  /// Sum of the transactions linked to the goal.
  final int taggedCents;
  final GoalPlan plan;

  /// The text colour of the strip.
  final Color ink;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final text = Theme.of(context).textTheme;
    final sun = AgendaColors.of(context).sun;
    final small = text.labelMedium!.copyWith(color: ink);
    final numbers = agendaNumbers(small);
    String money(int cents) => shownAmount(context, cents, locale);
    Widget line(Widget start, Widget end) => Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      children: [start, end],
    );
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 7,
          children: [
            line(
              Text(goal.title, style: text.titleSmall?.copyWith(color: ink)),
              Text(
                l10n.goalDaysLeft(plan.daysLeft),
                style: small.copyWith(color: sun),
              ),
            ),
            ExcludeSemantics(
              child: LinearProgressIndicator(
                value: goal.progressPercent(taggedCents).clamp(0, 1).toDouble(),
                minHeight: 6,
                borderRadius: BorderRadius.circular(3),
                color: sun,
                backgroundColor: ink.withValues(alpha: 0.2),
              ),
            ),
            line(
              Text(l10n.goalPlanGap(money(plan.leftCents)), style: numbers),
              Text(
                plan.gapCents == 0
                    ? l10n.goalPlanCovered
                    : l10n.amountPerDay(money(plan.gapPerDayCents)),
                style: numbers,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
