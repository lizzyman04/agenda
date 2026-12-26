import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/presentation/finance/widgets/dashboard/spending_slices.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

/// Spending by category of a month as a donut, with names and amounts below.
/// Without spending, only [emptyChartMessage].
class SpendingPieChart extends StatelessWidget {
  const SpendingPieChart({
    required this.categorySpend,
    required this.categories,
    required this.locale,
    required this.emptyChartMessage,
    super.key,
  });

  /// Expense spending grouped by categoryId for the selected month.
  final Map<int, int> categorySpend;

  /// All categories used to resolve display names for the legend.
  final List<TransactionCategory> categories;


  /// Locale used by [shownAmount] for thousands/decimal separators.
  final Locale locale;

  /// Centered message shown when [categorySpend] is empty.
  final String emptyChartMessage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    if (categorySpend.isEmpty) {
      return Center(
        child: Text(
          emptyChartMessage,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: cs.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      );
    }

    final slices = spendingSlices(context, categorySpend, categories, locale);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 220,
          child: PieChart(
            PieChartData(
              sections: [
                for (final e in slices)
                  PieChartSectionData(
                    value: e.cents / 100,
                    title: '',
                    color: e.color,
                    radius: 64,
                  ),
              ],
              centerSpaceRadius: 48,
              sectionsSpace: 2,
            ),
          ),
        ),
        const SizedBox(height: 16),
        for (final e in slices)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: e.color,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${e.name} · ${shownAmount(context, e.cents, locale)}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
