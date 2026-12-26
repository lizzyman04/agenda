import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// How much of a category's limit is spent. The bar turns to a warning from
/// 80% and to an alert from 100%; the percentage says the same in text.
class BudgetProgressBar extends StatelessWidget {
  const BudgetProgressBar({
    required this.categoryName,
    required this.spentCents,
    required this.limitCents,
    required this.locale,
    required this.onTap,
    super.key,
  });

  final String categoryName;
  final int spentCents;

  /// Above zero.
  final int limitCents;
  final Locale locale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final colors = AgendaColors.of(context);
    final ratio = spentCents / limitCents;
    final color = switch (ratio) {
      >= 1 => colors.bad,
      >= 0.8 => colors.warn,
      _ => cs.primary,
    };
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(categoryName, style: theme.textTheme.bodyLarge),
                ),
                Text(
                  '${(ratio * 100).round()}%',
                  style: agendaNumbers(
                    theme.textTheme.bodyLarge!.copyWith(color: color),
                  ),
                ),
              ],
            ),
            ExcludeSemantics(
              child: LinearProgressIndicator(
                value: ratio.clamp(0, 1).toDouble(),
                minHeight: 10,
                borderRadius: BorderRadius.circular(5),
                color: color,
                backgroundColor: cs.surfaceContainerHighest,
              ),
            ),
            Text(
              l10n.amountOf(
                shownAmount(context, spentCents, locale),
                shownAmount(context, limitCents, locale),
              ),
              style: agendaNumbers(
                theme.textTheme.bodyMedium!.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
