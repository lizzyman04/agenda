# presentation/finance/screens

Route-level widgets for the finance side, excluding savings goals (which
live in `../goals/screens/`).

## Responsibility

Own the cubit, own the form controllers, and wire state to the widgets in
`../widgets/`. Load/save logic is delegated to the `*_form_logic.dart`
files in `../`.

## Files

| File | Lines | Role |
|------|------:|------|
| `finance_overview_screen.dart` | 108 | The Finanças tab: `DashboardFigures` and the list of sections, which stays usable while the figures load or fail |
| `finance_section_screen.dart` | 62 | `FinanceSection` and `FinanceSectionScreen` — one finance list as a page with a title |
| `transaction_list_screen.dart` | 132 | Transactions by day, filtered by all, income or expenses; a swipe deletes, with undo |
| `transaction_form_screen.dart` | 140 | Create or edit a transaction, with the amount on a number pad |
| `budget_overview_screen.dart` | 148 | This month's total, the categories with a limit and those without one |
| `debt_list_screen.dart` | 131 | Totals and the debts to pay, to receive and paid; the check marks as paid, a swipe deletes, with undo |
| `debt_form_screen.dart` | 111 | Create/edit a debt |
| `recurring_payment_screen.dart` | 120 | The monthly totals, then income and expenses, paused ones included, each with a switch; a swipe deletes, with undo |
| `recurring_payment_form_screen.dart` | 150 | Create/edit a recurring bill or income |

## Conventions in this slice

- **The screen owns the controllers** and disposes them. The page, the
  fields and the checks come from `../widgets/form/`.
- **Awaited pop, then cubit.** A picker or sheet returns a value; the
  screen applies it in `setState` and only then calls the cubit. Never
  `unawaited(...)` from inside a sheet — that emits during teardown and
  races controller disposal.
- **Undo goes through `offerUndo`** (`presentation/tasks/task_actions.dart`),
  which hides the previous message first: the visible undo always belongs to
  the last delete.

## Upstream dependencies

`application/finance/` (`TransactionCubit`, `BudgetCubit`, `DebtCubit`,
`RecurringPaymentCubit`, `HomeDashboardCubit` and their states) ·
`domain/finance/` · `../` (form logic and the transaction form model) ·
`../widgets/` · `core/utils/` · `generated/l10n/` ·
`config/di/injection.dart`.
