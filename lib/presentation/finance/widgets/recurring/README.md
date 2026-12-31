# presentation/finance/widgets/recurring

The recurring payment row and the names of the cycles.

## Responsibility

Render recurring payments. The form is made of the pieces in `../form/`.

## Files

| File | Lines | Role |
|------|------:|------|
| `recurring_payment_card.dart` | 79 | One recurring payment with the switch that pauses it; a paused one is dimmed, its switch is not |
| `recurring_summary.dart` | 31 | Monthly recurring income (MRR), expenses and what is left, from `monthly_recurring.dart` |
| `cycle_name.dart` | 15 | The name of a cycle, for the row and the form |

## Conventions in this slice

- **A paused row dims, but its toggle does not.** The card wraps only the
  `MoneyRow` in `Opacity`, leaving the `Switch` at full strength.
  That switch is the sole control that can resume a paused payment,
  so dimming it along with the row would make the recovery path look
  disabled. The paused/active label goes through `AppLocalizations`.

## Upstream dependencies

`domain/finance/recurring/` (`RecurringPayment`, `RecurringCycle`) ·
`../money_row.dart` · `../swipe_to_delete.dart` · `generated/l10n/`.
