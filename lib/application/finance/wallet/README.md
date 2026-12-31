# application/finance/wallet

Wallets: where the money is, and moving it.

| File | Role |
|------|------|
| `wallet_cubit.dart` | The active wallets with their balances, and the one used last |
| `wallet_state.dart` | Its state |
| `money_mover.dart` | Moves money from a wallet to a goal or to another wallet, with undo |

- A transaction without a wallet, or with a deleted one, counts in the default
  wallet, so the balances always add up to the total balance.
- A fee is an expense of the wallet that pays it, saved and undone with the
  move.
- Money moved to a goal is an expense linked to it: it leaves the balance,
  counts as saved, and is left out of spending and budgets.
