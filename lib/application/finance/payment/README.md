# application/finance/payment

Records payments of debts and recurring payments.

## Files

| File | Lines | Role |
|------|------:|------|
| `payment_recorder.dart` | 111 | `PaymentRecorder`: adds or takes back a payment of a debt or a recurring entry, and puts off asking about one |
| `payment_ledger.dart` | 92 | `PaymentLedger`: keeps the payment and its transaction in step |

## Conventions in this slice

- **Both or neither.** The transaction is created first; if the payment is not
  saved, it is deleted again.
- **Null means nothing was saved.** Otherwise the answer is the undo.
- **Only the user moves `nextDueDate`.** It advances when a payment is
  recorded, never because a date went by.

## Upstream dependencies

`domain/finance/` (`debt`, `recurring`, `payment`, `transaction`).
