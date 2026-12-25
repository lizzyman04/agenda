## Technology Stack

Versions are pinned in `pubspec.yaml`.

| Package | Version | Purpose |
|---------|---------|---------|
| `isar_community` + `isar_community_flutter_libs` | 3.3.2 | Local database |
| `isar_community_generator`, `build_runner` | 3.3.2, 2.13.1 | Generate Isar schemas |
| `flutter_bloc`, `bloc` | 9.1.1, 9.2.0 | State management, Cubit first |
| `equatable` | 2.0.8 | Value equality for states |
| `get_it`, `injectable`, `injectable_generator` | 9.2.1, 2.7.1+4, 2.12.1 | Dependency injection |
| `flutter_local_notifications` | 21.0.0 | Reminders; needs compile SDK 35 or higher |
| `timezone`, `flutter_timezone` | 0.11.0, 5.0.2 | Scheduling in the device's time zone |
| `local_auth` | 3.0.1 | Biometric and device-credential checks |
| `flutter_secure_storage`, `crypto` | 10.0.0, 3.0.7 | PIN hash (PBKDF2) in Keychain or Keystore |
| `file_picker`, `csv` | 11.0.2, 8.0.0 | Backup export and import |
| `fl_chart` | 1.2.0 | Finance charts |
| `shared_preferences` | 2.5.5 | Non-sensitive preferences |
| `path_provider` | 2.1.5 | App folders |
| `intl`, `flutter_localizations` | 0.20.2, SDK | PT-BR and EN |
| `go_router` | 17.2.0 | Declared, not used yet; navigation is `Navigator` plus a tab shell |
| `bloc_test`, `mocktail` | 10.0.0, 1.0.5 | Tests |

### What NOT to Use

| Package | Reason |
|---------|--------|
| `isar`, `isar_flutter_libs` | Abandoned since April 2023; use the community fork |
| `provider`, `riverpod`, `flutter_riverpod`, `get` (GetX) | State management is BLoC/Cubit only |
| `hive`, `hive_flutter` | Redundant second database |
| `mockito` | Needs code generation; use `mocktail` |
| `freezed` | Sealed classes with `equatable` are enough |
| `flutter_screen_lock` | The app has its own PIN keypad |
| `syncfusion_flutter_charts` | Commercial license; use `fl_chart` |
| `easy_localization`, `slang` | ARB files with `flutter gen-l10n` are enough |
| `firebase_*`, `sentry_flutter` | Send data to external servers; breaks the privacy rule |
| `connectivity_plus`, `dio`, `http` | The app makes no network calls; CI checks this |
| `flutter_native_timezone` | Renamed; use `flutter_timezone` |
| `to_csv`, `json2csv_dart` | Wrappers; use `csv` directly |

### Platform Limits

- iOS holds at most 64 pending notifications; the planner keeps within that budget
- Exact alarms need a permission from Android 12 on; reminders fall back to inexact ones without it
- Store PINs only as a hash in secure storage, never in `shared_preferences`
