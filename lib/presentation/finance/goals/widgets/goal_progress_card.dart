import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// A goal as a block of colour with what is saved so far.
///
/// In the list it shows the title; on the goal's own page, with [large], the
/// percentage takes its place.
class GoalProgressCard extends StatelessWidget {
  const GoalProgressCard({
    required this.goal,
    required this.taggedTransactionsCents,
    required this.locale,
    this.large = false,
    this.onTap,
    super.key,
  });

  final SavingsGoal goal;

  /// Sum of the transactions linked to this goal.
  final int taggedTransactionsCents;
  final Locale locale;
  final bool large;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final colors = AgendaColors.of(context);
    final ink = colors.onBlock;
    final progress = goal.progressPercent(taggedTransactionsCents);
    final percent = '${(progress * 100).floor()}%';
    final numbers = agendaNumbers(text.bodyMedium!.copyWith(color: ink));
    return Material(
      // By id, so a goal keeps its colour from the list to its page.
      color: [colors.mint, colors.coral, colors.sun][goal.id % 3],
      borderRadius: BorderRadius.circular(AgendaRadii.block),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (large)
                Text(
                  percent,
                  textScaler: MediaQuery.textScalerOf(
                    context,
                  ).clamp(maxScaleFactor: 1.4),
                  style: agendaNumbers(
                    TextStyle(fontSize: 56, height: 1.1, color: ink),
                  ).copyWith(fontWeight: FontWeight.w600),
                )
              else
                Text(
                  goal.title,
                  style: text.headlineSmall?.copyWith(color: ink),
                ),
              SizedBox(height: large ? 48 : 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.amountOf(
                        shownAmount(
                          context,
                          goal.amountSavedCents(taggedTransactionsCents),
                          locale,
                        ),
                        shownAmount(context, goal.targetAmountCents, locale),
                      ),
                      style: numbers,
                    ),
                  ),
                  if (!large)
                    Text(
                      percent,
                      style: numbers.copyWith(fontWeight: FontWeight.w600),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              ExcludeSemantics(
                child: LinearProgressIndicator(
                  value: progress.clamp(0, 1).toDouble(),
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(5),
                  color: ink,
                  backgroundColor: ink.withValues(alpha: 0.18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
