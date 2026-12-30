# presentation/finance/widgets/dashboard

The figures of the finance overview and its month navigation.

## Responsibility

Render the dashboard figures produced by `HomeDashboardCubit`. Every
number arrives already computed — nothing here sums a transaction list.

## Files

| File | Lines | Role |
|------|------:|------|
| `dashboard_figures.dart` | 74 | `DashboardFigures` — balance and net-worth summary, month navigation, and the spending pie and bar charts, from a `HomeDashboardLoaded`. Also holds the dev-default currency symbol (MZN, D-16) |
| `dashboard_month_header.dart` | 78 | `MonthNavigationHeader` (previous/next month; the forward arrow is disabled when the current calendar month is selected, D-10) and `EmptyChartMessage` (centred "no expenses this month" text) |
| `dashboard_summary_card.dart` | 101 | Balance and net worth |
| `spending_slices.dart` | 74 | `spendingSlices`: names, amounts and colours for both charts; no colour repeats, the smallest categories are added up as "other" |
| `spending_pie_chart.dart` | 99 | Spending by category as a donut, with names and amounts |
| `spending_bar_chart.dart` | 119 | The same spending as bars |

## Conventions in this slice

- **The chart section stays visible when empty.** Per UI-SPEC, a month with
  no expense categories renders `EmptyChartMessage` inside the chart area
  rather than hiding the section — the layout must not jump between months.
- **No forward navigation past today.** `onNext` is `null` for the current
  month, which disables the arrow rather than hiding it.

## Upstream dependencies

`application/finance/dashboard/` (`HomeDashboardCubit`,
`HomeDashboardState`) · `domain/finance/category/` ·
`dashboard_summary_card.dart`, `../spending_pie_chart.dart`,
`spending_bar_chart.dart` · `core/utils/amount_formatter.dart` ·
`generated/l10n/`.
