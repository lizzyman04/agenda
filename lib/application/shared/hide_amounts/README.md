# application/shared/hide_amounts

Owns the choice to hide amounts on screen (UX-08) and persists it.

## Files

| File | Lines | Role |
|------|------:|------|
| `hide_amounts_cubit.dart` | 22 | `HideAmountsCubit` — a `Cubit<bool>` read from `SharedPreferences` on construction; `toggle` applies the other choice, then stores it |

`AgendaApp` feeds the state to `AmountVisibility`, which every widget that
shows money goes through.

## Upstream dependencies

`core/constants/storage_keys.dart` · `shared_preferences`.
