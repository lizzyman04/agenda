# application/shared/currency

Owns the app-wide currency and persists its ISO code.

## Files

| File | Lines | Role |
|------|------:|------|
| `currency_cubit.dart` | 22 | `CurrencyCubit` — a `Cubit<Currency>` read on construction; an unknown code means the metical |

`AgendaApp` feeds the symbol to `AmountVisibility`, which every widget that
shows money goes through. Changing it converts nothing.

## Upstream dependencies

`core/constants/` (`Currencies`, `StorageKeys`) · `shared_preferences`.
