# Configuration

Package versions are in `pubspec.yaml`, and lint rules are in
`analysis_options.yaml` (`very_good_analysis`, without mandatory API docs).

## App identity

`lib/core/config/app_config.dart` holds the name, the version, the schema
version and the package id `com.lizzyman04.agenda`. Keep the version equal to
the one in `pubspec.yaml`.

## Android

| Setting | Value |
|---------|-------|
| SDK versions | Flutter defaults |
| Java and Kotlin target | 17 |
| System backup | Off (`allowBackup=false`) |
| Permissions | Notifications, boot completed, exact alarms, vibrate, biometrics |

The release build has no internet permission. It is signed with the debug key:
set up a release key in `android/app/build.gradle.kts` before publishing.

## Translations

`l10n.yaml` points to the ARB files in `lib/config/l10n/`. Portuguese
is the template and the default; English is the second language. The output in
`lib/generated/l10n/` is committed.

## Stored preferences

Names are in `lib/core/constants/storage_keys.dart`.

| Group | Keys |
|-------|------|
| App | `schema_version`, `locale`, `privacy_statement_shown` |
| Lock | `pin_configured`, `biometric_unlock_enabled`, `lock_timeout_seconds`, `secure_storage_initialized` |
| Quiet hours | `quiet_hours_enabled`, `quiet_hours_start`, `quiet_hours_end` (minutes of the day) |
| Display | `currency`, `hide_amounts`, `daily_quote_enabled`, `daily_quote_shown_on`, `last_wallet_id` |
| Notifications | `notif_enabled_*`, `notif_briefing_minutes`, `notif_quote_*`, `notif_permission_asked`, `auto_start_told`, `notif_alert_state` |

The PIN hash and the failed attempts are in secure storage, under the names in
`secure_storage_keys.dart`.

## Default values

`lib/core/constants/app_constants.dart` holds the numbers behind the rules:

| Rule | Value |
|------|-------|
| Undo window | 5 seconds |
| 1-3-5 slots | 1, 3 and 5 |
| Budget alerts | 80% and 100% |
| Quiet hours | 22:00 to 07:00; a task with a time rings anyway |
| Task reminder | 30 minutes before |
| Daily briefing | 08:00 |
| Quote | 09:00; random quotes pick a time from 08:00 to 21:00, once every 3 days. The app also opens with one, once a day |

## CI

`.github/workflows/ci.yml` runs on every push and pull request to `main`:

1. Install packages, generate code and translations
2. Analyze
3. Check the architecture rules
4. Fetch Isar Core, then run all tests with coverage
5. Fail if `http`, `dio`, `firebase_*`, `sentry_flutter` or `connectivity_plus`
   is in `pubspec.yaml`

`.github/workflows/deploy.yml` publishes `landing/` when it changes on `main`.
