# presentation/finance/widgets

Finance widgets. The files directly in this directory are the ones shared
across two or more entities; anything used by exactly one entity lives in
that entity's subdirectory.

## Responsibility

Render what they are given. Nothing here constructs a cubit.

## Layout

```
widgets/
├── (this directory)  widgets shared across entities
├── form/         the pieces of every form and sheet
├── transaction/  the transactions of a day
├── recurring/    the recurring payment row and the monthly totals
├── debt/         the debt row and the totals
├── budget/       the limits and their sheet
└── dashboard/    the figures, the charts and the month header
```

### widgets/ (top level)

| File | Lines | Role |
|------|------:|------|
| `finance_empty_state.dart` | 49 | Empty state for every finance list — body text plus a required CTA `FilledButton`. Keeps its constructor but its `build` returns the shared `presentation/shared/widgets/AppEmptyState`, so finance and task empty states render from one layout |
| `transaction_card.dart` | 45 | One transaction: the note with the category below, or only the category |
| `money_row.dart` | 83 | `MoneyRow`: title, line below and amount; with large text the amount goes under the title |
| `swipe_to_delete.dart` | 49 | `SwipeToDelete`: swipe left to delete, with the same action for screen readers |
| `finance_list.dart` | 38 | `FinanceList`: the scrolling body of a finance page and its add button |
| `summary_hero.dart` | 109 | `SummaryHero`: one large amount at the top of a list, an optional bar and smaller figures side by side |

## Conventions in this slice

- **Shared here, entity-specific in a subdirectory.** A widget moves up
  into this directory the moment a second entity uses it.
- **Charts take an already-aggregated `Map<int, int>`** (categoryId →
  cents). They never sum transactions themselves; that is the dashboard
  aggregator's job.
- **Colour is semantic, not literal.** Income/expense colours come from
  `config/theme/agenda_colors.dart`, and both charts share one palette
  so the pie and the bar agree.

## Upstream dependencies

`domain/finance/` (`Transaction`, `TransactionCategory`,
`TransactionType`) · `config/theme/agenda_colors.dart` ·
`core/utils/amount_formatter.dart` · `presentation/shared/widgets/`
(`AppEmptyState`) · `fl_chart` · `generated/l10n/`.
