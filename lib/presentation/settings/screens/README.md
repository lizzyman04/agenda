# presentation/settings/screens

The Settings page.

## Responsibility

Lay out the sections in the D-10 order and route each link row to its feature
page. The only state it owns is the Security section's
`SecuritySettingsCubit`.

## Files

| File | Lines | Role |
|------|------:|------|
| `settings_screen.dart` | 134 | `SettingsScreen` — owns `SecuritySettingsCubit` and refreshes the biometrics on `resumed`. One `CardSection` each for General (language, currency, appearance, quote of the day), Security, Notifications, Data and About. `SettingsLinkTile` rows push the feature pages |
| `currency_screen.dart` | 69 | `CurrencyScreen` — searchable list of currencies; a tap applies one and goes back |

## Conventions in this slice

- **Mount, never rebuild.** Link rows push the existing feature pages with
  their no-argument constructors; nothing is passed in or provided around
  them.
- **Scroll, never overflow.** At 200% text on a 320x568 viewport the list
  scrolls to the version row with no overflow.

## Upstream dependencies

`application/settings/` · `config/di/` · `../security/` · `../widgets/` · `presentation/notifications/screens/` ·
`presentation/backup/screens/` · `presentation/onboarding/screens/` ·
`core/config/` · `generated/l10n/`.
