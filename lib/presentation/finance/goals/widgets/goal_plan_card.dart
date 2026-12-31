import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/finance/goal/goal_plan.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/money_row.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// What [plan] says in one sentence: the recurring income is enough, or how
/// much has to come from somewhere else.
String goalVerdict(BuildContext context, GoalPlan plan) {
  final l10n = AppLocalizations.of(context);
  final locale = Localizations.localeOf(context);
  if (plan.gapCents == 0) return l10n.goalPlanCovered;
  final gap = shownAmount(context, plan.gapCents, locale);
  if (plan.daysLeft < 2) return l10n.goalPlanGap(gap);
  return l10n.goalPlanGapDaily(
    gap,
    shownAmount(context, plan.gapPerDayCents, locale),
  );
}

/// How to reach a goal in time: the recurring income that comes before the
/// deadline, the bills it has to pay first and what is missing.
class GoalPlanCard extends StatelessWidget {
  const GoalPlanCard({required this.plan, super.key});

  final GoalPlan plan;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final date = DateFormat.MMMd(l10n.localeName);
    final text = Theme.of(context).textTheme;
    Widget row(GoalMoney m) => MoneyRow(
      title: m.entry.title,
      subtitle: date.format(m.date),
      amount: '${m.entry.isIncome ? '+' : '−'} '
          '${shownAmount(context, m.cents, locale)}',
      amountColor: m.entry.isIncome ? AgendaColors.of(context).ok : null,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FormHeading(l10n.goalPlanTitle),
        DetailCard(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 10),
              child: Text(goalVerdict(context, plan), style: text.titleMedium),
            ),
            if (plan.incomes.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
                child: Text(l10n.goalPlanNone, style: text.bodyMedium),
              ),
            for (final m in plan.incomes) row(m),
            for (final m in plan.bills) row(m),
          ],
        ),
      ],
    );
  }
}
