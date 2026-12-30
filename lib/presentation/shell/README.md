# presentation/shell

The app's bottom-navigation frame.

## Responsibility

Hold the three tabs (Hoje, Tarefas, Finanças), the add button, and the
selected tab, which code outside the shell can change.

## Files

| File | Lines | Role |
|------|------:|------|
| `app_shell.dart` | 82 | `AppShell` — `NotificationTapListener` around the `IndexedStack` of tabs; opens the right form for the add button; back returns to Hoje |
| `shell_nav_bar.dart` | 72 | `ShellNavBar` — the `NavigationBar` with the add button beside it |
| `shell_navigation.dart` | 10 | `AppTab` and the `appTab` notifier |

## Conventions in this slice

- **Selection lives in a notifier, not in widget state**, so notification
  routing and Hoje can switch tabs.
- **The add button follows the tab**: a transaction on Finanças, a task
  elsewhere, due today when added from Hoje.

## Upstream dependencies

`presentation/today/screens/` · `presentation/tasks/` ·
`presentation/finance/screens/` · `presentation/notifications/routing/` ·
`generated/l10n/`.
