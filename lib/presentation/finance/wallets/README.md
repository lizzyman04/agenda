# presentation/finance/wallets

Where the money is, and moving it.

| File | Role |
|------|------|
| `wallet_actions.dart` | Creates, renames and deletes wallets, and opens the move sheet |
| `wallet_operations.dart` | Deposits, withdraws or transfers inside a wallet |
| `money_moves.dart` | Saves a move and its fee, with undo |
| `save_to_goal.dart` | Takes money from a wallet into a goal |
| `screens/` | The page with the wallets |
| `widgets/` | The sheets and the wallet pills |

- The default wallet always exists and cannot be deleted. It is called
  "Wallet" until the user names it.
- A deposit is income and a withdrawal an expense. Linked to a goal, the money
  is saved in it: a deposit is then recorded as income and as saving.
- Deleting a wallet passes its money to the default one.
