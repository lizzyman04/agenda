# presentation/settings/widgets

The Settings entry point and the list's building blocks.

## Responsibility

Open Settings from Hoje, and let the user switch the app language and appearance.

## Files

| File | Lines | Role |
|------|------:|------|
| `settings_gear_button.dart` | 26 | `SettingsGearButton` — `IconButton(Icons.settings_outlined)` with tooltip `settingsTitle` that pushes `SettingsScreen` (D-09). Lives in `TaskListScreen`'s AppBar actions only |
| `settings_link_tile.dart` | 36 | `SettingsLinkTile` — a row that pushes a feature page |
| `language_dialog.dart` | 76 | `LanguageTile` (`Icons.language`, `languageLabel`, current endonym watched from `LocaleCubit`, chevron) and `showLanguageDialog` — an `AlertDialog` whose two `RadioListTile<Locale>` sit under one `RadioGroup<Locale>` (no deprecated per-tile `groupValue`/`onChanged`). Selecting calls `LocaleCubit.setLocale` and pops at once; the only action is Cancel |
| `appearance_dialog.dart` | 77 | `AppearanceTile` (`appearanceLabel`, current choice watched from `AppearanceCubit`, chevron) and `showAppearanceDialog` — system, light or dark, applied at once like the language |
| `currency_tile.dart` | 31 | `CurrencyTile` — the current currency; opens `CurrencyScreen` |
| `daily_quote_tile.dart` | 25 | `DailyQuoteTile` — the switch of the quote of the day |
| `feature_intro_tile.dart` | 25 | `FeatureIntroTile` — switches the feature introductions on or off |
| `guides_tile.dart` | 35 | `GuidesTile` — opens the guides of the site in the browser |
| `currency_style.dart` | 48 | `CurrencyStyle` — MT or MZN, on the left or on the right of the amount |

## Conventions in this slice

- **Exactly two languages, no system option** (D-11). The labels are the
  `languageNamePtBr` / `languageNameEn` endonyms, identical in both locales.
- **Radios use `RadioGroup`.** Flutter 3.41 deprecates `groupValue` and
  `onChanged` on `RadioListTile`; the group ancestor owns them.

## Upstream dependencies

`application/shared/` (`LocaleCubit`, `AppearanceCubit`) · `../screens/` ·
`generated/l10n/`.
