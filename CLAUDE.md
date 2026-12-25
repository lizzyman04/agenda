<!-- GSD:project-start source:PROJECT.md -->
## Project

**AGENDA** is a private mobile app for Android and iOS that brings tasks and personal finances together: Eisenhower Matrix, 1-3-5 Rule and GTD on one side; income, expenses, budgets, savings goals and debts on the other. Everything is stored on the user's device.

**Core Value:** A user can open AGENDA at any moment and immediately see what needs doing and where their money stands, without an internet connection.

### Constraints

- **Privacy**: No data may leave the device. No analytics, no external crash reporting, no cloud sync
- **Tech stack**: Flutter, Isar Community, BLoC/Cubit and GetIt. Decided, not up for debate
- **Platform**: Android and iOS only
- **Connectivity**: Fully functional offline; no feature may need the internet
- **Language**: Code in English; UI in PT-BR with an EN switch
<!-- GSD:project-end -->

<!-- GSD:stack-start source:research/STACK.md -->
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
<!-- GSD:stack-end -->

<!-- GSD:conventions-start source:CONVENTIONS.md -->
## Conventions

- Hand-written files in `lib/` stay at or under 150 lines, and folders at or under 10 Dart files
- Every folder under `lib/presentation/` and `lib/application/` has a README; update it with the code
- Package imports only (`package:agenda/...`)
- Repositories return `Result<T>` and never throw; cubits map errors to a state
- Money is integer cents; enums are stored by name; deletes set `deletedAt`
- Totals read every record; only lists on screen are capped
- UI text comes from the ARB files in `lib/config/l10n/`, in both languages

Check before committing:

```bash
flutter analyze --no-fatal-infos --fatal-warnings
dart run tool/check_architecture.dart
flutter test
```
<!-- GSD:conventions-end -->

<!-- GSD:architecture-start source:ARCHITECTURE.md -->
## Architecture

Seven layers under `lib/`: `presentation`, `application`, `infrastructure`, `data`, `domain`, `core`, `config`. `domain` is pure Dart and depends only on `core`. See `docs/ARCHITECTURE.md`.
<!-- GSD:architecture-end -->

<!-- GSD:skills-start source:skills/ -->
## Project Skills

No project skills found. Add skills to any of: `.claude/skills/`, `.agents/skills/`, `.cursor/skills/`, or `.github/skills/` with a `SKILL.md` index file.
<!-- GSD:skills-end -->

<!-- GSD:workflow-start source:GSD defaults -->
## GSD Workflow Enforcement

Before using Edit, Write, or other file-changing tools, start work through a GSD command so planning artifacts and execution context stay in sync.

Use these entry points:
- `/gsd-quick` for small fixes, doc updates, and ad-hoc tasks
- `/gsd-debug` for investigation and bug fixing
- `/gsd-execute-phase` for planned phase work

Do not make direct repo edits outside a GSD workflow unless the user explicitly asks to bypass it.
<!-- GSD:workflow-end -->



<!-- GSD:profile-start -->
## Developer Profile

> Profile not yet configured. Run `/gsd-profile-user` to generate your developer profile.
> This section is managed by `generate-claude-profile` -- do not edit manually.
<!-- GSD:profile-end -->
