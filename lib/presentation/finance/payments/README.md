# presentation/finance/payments

The pages of one debt and one recurring bill or income, and the payments made on them.

## Files

| File | Lines | Role |
|------|------:|------|
| `payment_actions.dart` | 105 | `payDebt`, `payRecurring` and taking a payment back: ask, record through `PaymentRecorder`, offer undo |
| `payment_apply.dart` | 52 | Runs a change with a message and undo, and finds its category |
| `due_actions.dart` | 48 | `confirmDue` and `putOffDue`, the one-tap answers of the card on Hoje |

`screens/` holds the two pages and `widgets/` their pieces; each has its README.

## Conventions in this slice

- **The sheet only asks.** `PaySheet` pops with a `PaymentEntry`; nothing is
  saved until it has closed.
- **Every change has undo**, and the undo also puts the transaction back.
- **Lists stay in the cubits.** The pages read `DebtCubit` and
  `RecurringPaymentCubit`. The debts reload by themselves; the recurring
  payments are reloaded here.

## Upstream dependencies

`application/finance/payment/` · `domain/finance/payment/` ·
`presentation/tasks/task_actions.dart` (`offerUndo`).
