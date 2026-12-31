import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/finance/goal/savings_goal_contribution.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/money_row.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// What went into a goal, typed on it or moved from a wallet, newest first. Empty without any.
class ContributionHistoryList extends StatelessWidget {
  const ContributionHistoryList({
    required this.contributions,
    required this.locale,
    this.tagged = const [],
    super.key,
  });

  final List<SavingsGoalContribution> contributions;
  final Locale locale;

  /// The transactions linked to the goal.
  final List<Transaction> tagged;

  @override
  Widget build(BuildContext context) {
    final rows = [
      for (final c in contributions) (c.date, c.note, c.amountCents),
      for (final t in tagged) (t.date, t.note, t.amountCents),
    ]..sort((a, b) => b.$1.compareTo(a.$1));
    if (rows.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TaskGroupTitle(l10n.contributionHistory),
        DetailCard(
          children: [
            for (final (date, note, cents) in rows)
              MoneyRow(
                title: DateFormat.yMMMd(l10n.localeName).format(date),
                subtitle: note,
                amount: '+${shownAmount(context, cents, locale)}',
                amountColor: AgendaColors.of(context).ok,
              ),
          ],
        ),
      ],
    );
  }
}
