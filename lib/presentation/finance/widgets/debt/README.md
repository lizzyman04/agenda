# presentation/finance/widgets/debt

The debt row and the totals above the list.

## Responsibility

Render debts. The form is made of the pieces in `../form/`.

## Files

| File | Lines | Role |
|------|------:|------|
| `debt_card.dart` | 56 | One debt: a check for paid, the person and the date |
| `debt_totals.dart` | 74 | What is still to pay and to receive, on two blocks |

## Conventions in this slice

- **A late debt has its date in red**, unless it is paid.
- **Only open debts are added up.**

## Upstream dependencies

`domain/finance/debt/` (`Debt`) · `../money_row.dart` · `../swipe_to_delete.dart` ·
`config/theme/agenda_colors.dart` · `generated/l10n/`.
