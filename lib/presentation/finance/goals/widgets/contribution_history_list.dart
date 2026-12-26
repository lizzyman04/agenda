import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/finance/goal/savings_goal_contribution.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/money_row.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The contributions typed on a goal, newest first. Empty without any.
class ContributionHistoryList extends StatelessWidget {
  const ContributionHistoryList({
    required this.contributions,
    required this.locale,
    super.key,
  });

  final List<SavingsGoalContribution> contributions;
  final Locale locale;

  @override
  Widget build(BuildContext context) {
    if (contributions.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TaskGroupTitle(l10n.contributionHistory),
        DetailCard(
          children: [
            for (final c in contributions.reversed)
              MoneyRow(
                title: DateFormat.yMMMd(l10n.localeName).format(c.date),
                subtitle: c.note,
                amount: '+${shownAmount(context, c.amountCents, locale)}',
                amountColor: AgendaColors.of(context).ok,
              ),
          ],
        ),
      ],
    );
  }
}
