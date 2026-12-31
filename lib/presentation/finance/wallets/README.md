# presentation/finance/wallets

Where the money is, and moving it.

| File | Role |
|------|------|
| `wallet_actions.dart` | Opens the sheets, saves what they answer and offers undo |
| `save_to_goal.dart` | Takes money from a wallet into a goal |
| `screens/` | The page with the wallets |
| `widgets/` | The sheets and the wallet pills |

- The default wallet always exists and cannot be deleted. It is called
  "Wallet" until the user names it.
- Deleting a wallet passes its money to the default one.
