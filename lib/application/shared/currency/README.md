# application/shared/currency

Owns the app-wide currency and persists its ISO code.

## Files

| File | Lines | Role |
|------|------:|------|
| `currency_cubit.dart` | 41 | `CurrencyCubit` — the currency, its symbol or code, and its side; read on construction, an unknown code means the metical |
| `shown_currency.dart` | 27 | `ShownCurrency` — the state: the currency and how amounts show it |

`AgendaApp` feeds the symbol and its side to `AmountVisibility`, which every widget that
shows money goes through. Changing it converts nothing.

## Upstream dependencies

`core/constants/` (`Currencies`, `StorageKeys`) · `shared_preferences`.
