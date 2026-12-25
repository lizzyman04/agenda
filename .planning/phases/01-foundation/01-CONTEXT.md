# Phase 1: Foundation

A runnable app with the layers, database, dependency injection, two languages and offline guarantee that everything else builds on.

<decisions>

## Decisions

### App Identity
- **D-01:** Package name: `com.lizzyman04.agenda`
- **D-02:** Display name: `AGENDA` (all caps)
- **D-03:** Scaffold for Android + iOS only — no web or desktop directories
- **D-04:** Minimum Flutter SDK: 3.38.1 (required by flutter_local_notifications v21)

### Failure Modeling
- **D-05:** Domain failures use a sealed `Failure` abstract class hierarchy — no exceptions in domain layer; exhaustive pattern matching at call sites
- **D-06:** Failure types are per-layer: `DatabaseFailure`, `ValidationFailure`, `NotificationFailure`, `BackupFailure`, `SecurityFailure` — defined in `core/failures/`
- **D-07:** Domain layer returns `Result<T>` — failures are values, never thrown

### Environment Configuration
- **D-08:** No env vars or dart-define flags — the app is fully local with no backend endpoints
- **D-09:** A single `AppConfig` class in `core/config/` holds compile-time constants: app name, version string, schema version integer, notification namespace ranges
- **D-10:** Debug vs release differences limited to logging only — verbose output in debug via `kDebugMode`, silent in release

### Code Quality
- **D-11:** Linting ruleset: `very_good_analysis` — strict rules enforce Clean Architecture layer boundaries and catch common Dart/Flutter issues
- **D-12:** Unit tests cover `MigrationRunner`, `Failure` types and `AppConfig`; trivial wiring is not tested
- **D-13:** Test file co-location: `test/` mirrors `lib/` structure (e.g., `test/core/failures/` for `lib/core/failures/`)

### Architecture
- **D-14:** Layer order: `core/ → domain/ → data/ → infrastructure/ → application/ → presentation/ → config/`; strict outer-depends-on-inner; `domain/` has zero Flutter imports
- **D-15:** All Isar-persisted enums annotated with `@enumerated(EnumType.name)`
- **D-16:** `IsarService` lives in `data/database/`; `MigrationRunner` called inside `IsarService.open()`; `schemaVersion` stored in `SharedPreferences` (readable before Isar opens)
- **D-17:** GetIt + injectable — `@injectable` annotations on all services/repositories; `configureDependencies()` called in `main()` before `runApp()`
- **D-18:** DI modules split by domain from day one: `CoreModule`, `TasksModule`, `FinanceModule`, `InfrastructureModule` — no single flat registration file
- **D-19:** `FlutterFragmentActivity` is the base class of `MainActivity` in `android/app/src/main/kotlin/` — required for `local_auth` biometrics (DATA-06)

### Localization
- **D-20:** Official `flutter gen-l10n` with ARB files — no third-party i18n package
- **D-21:** Two locales: `en` and `pt_BR`; `pt_BR` is the default locale
- **D-22:** ARB files in `lib/config/l10n/` — `app_en.arb` and `app_pt_BR.arb`
- **D-23:** Locale switching state managed by a `LocaleCubit` in `application/shared/` — persisted in `SharedPreferences`

### House rules (enforced by `tool/check_architecture.dart` in CI)
- No hand-written file under `lib/` exceeds 150 lines; the one exemption is listed in `tool/architecture_exemptions.dart`
- No directory holds more than 10 hand-written Dart files; features nest by entity
- Every directory under `lib/presentation/` and `lib/application/` has a README
- Line width is left to the `lines_longer_than_80_chars` lint; `dart format` is not enforced in CI

</decisions>
