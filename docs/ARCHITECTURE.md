# Architecture

AGENDA has seven layers. `domain` is the centre: it is pure Dart and knows
nothing about Flutter, Isar or plugins.

```
lib/
├── presentation/    Screens and widgets, by feature
├── application/     Cubits and their states
├── infrastructure/  Repository implementations and platform services
├── data/            Isar models, DAOs, mappers, backup files
├── domain/          Entities, rules and interfaces
├── core/            Result type, failures, constants, formatters
└── config/          Dependency injection, startup, translations
```

| Layer | May import |
|-------|------------|
| `core` | Nothing from the app |
| `domain` | `core` |
| `data` | `domain`, `core` |
| `infrastructure` | `data`, `domain`, `core` |
| `application` | `domain`, `core` |
| `presentation` | `application`, `domain`, `core`, and `getIt` from `config` |

`config` connects everything. Translations in `lib/generated/l10n/` are used by
`presentation` and by the notification texts in `infrastructure`.

## Data flow

```
Screen → Cubit → Repository (domain interface) → RepositoryImpl → DAO → Isar
   ↑        │
   └─ state ┘
```

1. A widget calls a method on a cubit.
2. The cubit calls a repository interface and gets a `Result<T>`.
3. The implementation uses a DAO and a mapper, and turns exceptions into a `Failure`.
4. The cubit emits a new state and the screen rebuilds.

List cubits also listen to `watchChanges()`, so a change made on one screen
reaches the others.

## Features

| Feature | Domain | Main cubits |
|---------|--------|-------------|
| Tasks | `Item`, `RecurrenceEngine` | `TaskListCubit`, `ProjectCubit`, `TodayCubit` |
| Finances | `Transaction`, `TransactionCategory`, `Budget`, `SavingsGoal`, `Debt`, `RecurringPayment` | One cubit per entity, `HomeDashboardCubit` |
| Notifications | Planner, quiet hours, slot budget | `NotificationSettingsCubit` |
| Backup | Snapshot, validation, preview | `BackupCubit`, `SafetyBackupsCubit` |
| App lock | Attempt ladder, relock rule | `AppLockCubit`, `LockScreenCubit`, `PinSetupCubit` |
| Settings | None | `SecuritySettingsCubit`, `LocaleCubit` |

### Notifications

The planner builds the full list of reminders from local data. A reconciler
compares it with what the system has pending and applies the difference on
start, on resume and after each change. iOS keeps at most 64 pending
notifications, so the planner stays within a budget of 60.

### Backup

An import is parsed, validated and previewed first. A safety backup is saved
next, and then all data is replaced in one transaction. A failure changes
nothing.

### App lock

`LockGate` sits in `MaterialApp.builder`, above every route, dialog and sheet.
The PIN is stored only as a salted PBKDF2 hash in secure storage, and failed
attempts are saved so that closing the app does not reset the cooldown.

## Startup

`main()` runs in this order:

1. `configureDependencies()` builds the GetIt graph
2. `IsarService.open()` opens the database
3. `startNotifications()` sets the time zone and the channels
4. `startAppLock()` prepares secure storage and the window protection
5. `runApp()` shows the lock screen, the privacy statement or the app

## Dependency injection

Repositories and cubits register themselves with `injectable` annotations.
Everything that needs a constructor call is in a module in `lib/config/di/`:
core, tasks, finance, backup, notifications and infrastructure.

Repositories are lazy singletons. Cubits are created per screen, except those
that `lib/app.dart` provides to the whole app.

## Database

Isar holds eight collections:

| Collection | Holds |
|------------|-------|
| `ItemModel` | Projects, tasks and subtasks, told apart by `type` |
| `TransactionModel` | Income and expenses |
| `TransactionCategoryModel` | Default and custom categories |
| `BudgetModel` | Monthly limit per category |
| `SavingsGoalModel` | Goals and their contributions |
| `DebtModel` | Money to pay and to receive, with the payments made |
| `RecurringPaymentModel` | Bills and income on a cycle, with the payments made |
| `WalletModel` | Wallets and the money moved between them; a transaction without one counts in the default |

- Money is stored as integer cents
- Enums are stored by name
- Deleting sets `deletedAt`, which makes undo possible
- The Eisenhower quadrant is computed from two flags and never stored
- Totals use uncapped queries; only lists on screen are capped

The schema version is in `AppConfig.schemaVersion`. To change the schema, raise
it and add a case to `MigrationRunner`.

## Navigation

`AppShell` holds the three tabs (Hoje, Tarefas, Finanças) in an `IndexedStack`,
and `appTab` holds the selected one. Other screens are pushed with
`Navigator`.

## Errors

Repositories never throw. They return `Success` or `Err` with one of five
failures: database, validation, notification, backup or security. Screens show
a translated message, never the raw one.

## House rules

CI checks these with `tool/check_architecture.dart`:

1. No hand-written file in `lib/` exceeds 150 lines
2. No folder holds more than 10 hand-written Dart files
3. Every folder under `lib/presentation/` and `lib/application/` has a README

Reviews check these:

4. Screens own cubits; widgets take data and callbacks
5. Sheets and dialogs own their controllers and return a value with
   `Navigator.pop`

[`lib/presentation/finance/goals/`](../lib/presentation/finance/goals/README.md)
is a good example to follow.
