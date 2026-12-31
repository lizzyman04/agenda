import 'package:agenda/domain/finance/goal/goals_progress.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/summary_hero.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// All goals together: saved, still to save, reached and the pace they ask
/// for.
class GoalsSummary extends StatelessWidget {
  const GoalsSummary({
    required this.goals,
    required this.taggedCents,
    super.key,
  });

  final List<SavingsGoal> goals;

  /// Sum of the transactions linked to each goal, by goal id.
  final Map<int, int> taggedCents;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final all = goalsProgress(goals, taggedCents);
    final now = DateTime.now();
    final monthly = goals.fold(
      0,
      (sum, g) => sum + (g.monthlyCents(taggedCents[g.id] ?? 0, now) ?? 0),
    );
    final share =
        all.targetCents == 0 ? 0.0 : all.savedCents / all.targetCents;
    String money(int cents) => shownAmount(context, cents, locale);
    return SummaryHero(
      label: l10n.goalsSaved,
      amount: money(all.savedCents),
      progress: share,
      lines: [
        (
          l10n.goalsOfTarget(money(all.targetCents)),
          '${(share * 100).floor()}%',
        ),
        (l10n.goalLeft, money(all.targetCents - all.savedCents)),
        (l10n.goalsReached, l10n.amountOf('${all.reached}', '${goals.length}')),
        if (monthly > 0) (l10n.goalsMonthlyPace, money(monthly)),
      ],
    );
  }
}
