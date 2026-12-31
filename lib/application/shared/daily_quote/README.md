# application/shared/daily_quote

Owns the quote the app opens with once a day (UX-10): the on/off choice and
the last day it was shown.

## Files

| File | Lines | Role |
|------|------:|------|
| `daily_quote_cubit.dart` | 37 | `DailyQuoteCubit` — a `Cubit<bool>` with the choice; `isDue` and `markShown` keep it to one quote a day, and a day starts at 05:00 |

`presentation/today/widgets/quote/daily_quote_gate.dart` decides the moment.

## Upstream dependencies

`core/constants/storage_keys.dart` · `shared_preferences`.
