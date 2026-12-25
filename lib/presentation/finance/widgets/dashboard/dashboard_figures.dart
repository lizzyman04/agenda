import 'package:agenda/application/finance/dashboard/home_dashboard_cubit.dart';
import 'package:agenda/application/finance/dashboard/home_dashboard_state.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/dashboard/dashboard_month_header.dart';
import 'package:agenda/presentation/finance/widgets/dashboard_summary_card.dart';
import 'package:agenda/presentation/finance/widgets/spending_bar_chart.dart';
import 'package:agenda/presentation/finance/widgets/spending_pie_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Dev-default currency symbol (MZN per D-16). Matches the hardcoded symbol
/// used by every other finance screen until a currency setting exists.
const String _currencySymbol = 'MT';

/// The figures of the finance overview: balance and net worth, the month,
/// and the spending charts. Lays out at its own height; the page scrolls.
class DashboardFigures extends StatelessWidget {
  const DashboardFigures({required this.state, super.key});

  final HomeDashboardLoaded state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final cubit = context.read<HomeDashboardCubit>();
    final month = state.selectedMonth;
    final now = DateTime.now();
    final isCurrentMonth = month.year == now.year && month.month == now.month;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashboardSummaryCard(
          balanceCents: state.balanceCents,
          netWorthCents: state.netWorthCents,
          currencySymbol: _currencySymbol,
          locale: locale,
        ),
        const SizedBox(height: 24),
        MonthNavigationHeader(
          selectedMonth: month,
          onPrev: () => cubit.selectMonth(
            DateTime(month.year, month.month - 1),
          ),
          onNext: isCurrentMonth
              ? null
              : () => cubit.selectMonth(
                    DateTime(month.year, month.month + 1),
                  ),
        ),
        const SizedBox(height: 16),
        if (state.categorySpend.isEmpty)
          EmptyChartMessage(selectedMonth: month, locale: locale)
        else ...[
          Text(
            l10n.spendingByCategory,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          SpendingPieChart(
            categorySpend: state.categorySpend,
            categories: state.categories,
            currencySymbol: _currencySymbol,
            locale: locale,
            emptyChartMessage: '',
          ),
          const SizedBox(height: 24),
          SpendingBarChart(
            categorySpend: state.categorySpend,
            categories: state.categories,
            currencySymbol: _currencySymbol,
            locale: locale,
            emptyChartMessage: '',
          ),
        ],
      ],
    );
  }
}
