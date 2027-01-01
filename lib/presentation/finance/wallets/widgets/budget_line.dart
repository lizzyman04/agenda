import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// The limit and the spending of this month, by category id.
typedef BudgetsByCategory = Map<int, ({int limitCents, int spentCents})>;

/// What a budget is left with once the amount typed is spent. Nothing for a
/// category without a limit.
class BudgetLine extends StatelessWidget {
  const BudgetLine({required this.budget, required this.amount, super.key});

  final ({int limitCents, int spentCents})? budget;
  final TextEditingController amount;

  @override
  Widget build(BuildContext context) {
    final budget = this.budget;
    if (budget == null || budget.limitCents <= 0) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    String money(int cents) => shownAmount(context, cents, locale);
    return ValueListenableBuilder(
      valueListenable: amount,
      builder: (context, typed, _) {
        final left =
            budget.limitCents -
            budget.spentCents -
            (parseAmountCentsOrNull(typed.text) ?? 0);
        return SheetHint(
          left < 0
              ? l10n.budgetOver(money(-left))
              : l10n.budgetLeftOf(money(left), money(budget.limitCents)),
          warns: left < 0,
        );
      },
    );
  }
}

/// A line that explains the choice above it.
class SheetHint extends StatelessWidget {
  const SheetHint(this.text, {this.warns = false, super.key});

  final String text;
  final bool warns;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        text,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: warns ? colors.error : colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
