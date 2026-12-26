# application/finance/recurring

Owns the **recurring payments** list — subscriptions, rent, and anything
else on a fixed cycle.

## Responsibility

Load, create, update and soft-delete recurring payments. The cycle itself
and the next-due-date maths are domain concepts
(`domain/finance/recurring/`).

## Files

| File | Lines | Role |
|------|------:|------|
| `recurring_payment_cubit.dart` | 87 | `RecurringPaymentCubit` — `start`, `createPayment`, `updatePayment`, `softDelete`, each followed by a reload |
| `recurring_payment_state.dart` | 43 | Sealed state family: Initial / Loading / Loaded / Error |

## Conventions in this slice

- **The one non-reactive list cubit.**
  `RecurringPaymentRepository` exposes no `watchChanges()` stream, so this
  cubit loads on demand via `start()` and reloads explicitly after each
  mutation. That is a deliberate, documented exception to the "list cubits
  subscribe" rule in `../README.md` — not an oversight. If a stream is
  added to the repository later, this cubit should adopt it.
- **Factory, not singleton** — a fresh instance per screen.
- **Paused payments stay in the list.** `isActive` is a pause flag, not a
  delete flag, and the list screen owns the only control that can un-pause
  a payment. So `getPayments()` returns paused rows too — filtering them
  out here would make pausing impossible to undo. Anything that needs
  only unpaused rows filters at its own call site and says so.

## Upstream dependencies

`domain/finance/recurring/` (`RecurringPayment`,
`RecurringPaymentRepository`) · `core/failures/` (`Result`, `Failure`).
