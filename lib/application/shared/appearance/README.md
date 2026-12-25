# application/shared/appearance

Owns the light, dark or system choice (UX-07) and persists it.

## Files

| File | Lines | Role |
|------|------:|------|
| `appearance_cubit.dart` | 28 | `AppearanceCubit` — a `Cubit<ThemeMode>` read from `SharedPreferences` on construction; `setMode` persists the name, then emits. Nothing stored, or an unknown value, is `ThemeMode.system` |

`AgendaApp` feeds the state to `MaterialApp.themeMode`; the colours themselves
are in `config/theme/`.

## Upstream dependencies

`core/constants/storage_keys.dart` · `shared_preferences` ·
`flutter/material.dart` (for the `ThemeMode` type only).
