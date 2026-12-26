import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// This month's expenses against the sum of the limits.
class BudgetTotal extends StatelessWidget {
  const BudgetTotal({
    required this.spentCents,
    required this.limitCents,
    super.key,
  });

  final int spentCents;
  final int limitCents;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium!.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return DetailCard(
      children: [
        Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.budgetSpentIn(
                  DateFormat.MMMM(l10n.localeName).format(DateTime.now()),
                ),
                style: muted,
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  shownAmount(context, spentCents, locale),
                  style: agendaNumbers(
                    theme.textTheme.headlineLarge!,
                  ).copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              if (limitCents > 0)
                Text(
                  l10n.budgetOfLimits(shownAmount(context, limitCents, locale)),
                  style: muted,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
