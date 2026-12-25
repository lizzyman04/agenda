<div align="center">

<h1>AGENDA</h1>

**Your tasks and your money, together. Private and offline.**

[![CI](https://github.com/lizzyman04/agenda/actions/workflows/ci.yml/badge.svg)](https://github.com/lizzyman04/agenda/actions/workflows/ci.yml)
[![Flutter](https://img.shields.io/badge/Flutter-3.41.4-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS-3DDC84?logo=android&logoColor=white)](#getting-started)
[![Privacy](https://img.shields.io/badge/privacy-100%25%20offline-0366ff)](#privacy)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)

[Website](https://lizzyman04.com/agenda/) ·
[Demo](https://lizzyman04.com/agenda/demo/) ·
[Documentation](#documentation) ·
[Contributing](CONTRIBUTING.md)

</div>

---

Open AGENDA at any moment and see **what needs doing** and **where your money
stands**, without an internet connection.

> **Status:** in development, not on the app stores yet. The
> [demo](https://lizzyman04.com/agenda/demo/) shows the design of the app in
> your browser.

## Features

**Tasks**

- Projects with subtasks and progress
- Eisenhower Matrix, 1-3-5 Rule and GTD over the same tasks
- Recurring tasks, search, filters and a 5-second undo

**Money**

- Income and expenses by category, with monthly budgets
- Savings goals, debts and recurring payments
- One dashboard for balance, net worth and spending
- A task can point to a savings goal or a debt

**Around both**

- Reminders and alerts scheduled on the device, with quiet hours
- Export and import in JSON or CSV
- PIN lock with biometric unlock
- Portuguese (Brazil) and English

## Screenshots

<div align="center">

| Tasks | Finances | Dashboard |
|:-----:|:--------:|:---------:|
| *(coming soon)* | *(coming soon)* | *(coming soon)* |

</div>

## Privacy

**Your data never leaves your device.**

- No account, no server, no cloud sync
- No analytics and no crash reporting
- No network packages: CI fails if one is added
- No internet permission in the Android release build

Backup files are saved where you choose and are not encrypted.

## Getting Started

You need Flutter 3.38.1 or newer (CI uses 3.41.4) and an Android or iOS device
or emulator.

```bash
git clone https://github.com/lizzyman04/agenda.git
cd agenda
flutter pub get
flutter run
```

The full setup is in [Getting Started](docs/GETTING-STARTED.md).

## Tech Stack

| Area | Choice |
|------|--------|
| App | Flutter, Android and iOS |
| State | Cubits with `flutter_bloc` |
| Database | `isar_community`, on the device |
| Dependency injection | `get_it` and `injectable` |
| Notifications | `flutter_local_notifications` |
| App lock | `local_auth`, `flutter_secure_storage` |
| Charts | `fl_chart` |
| Tests | `flutter_test`, `bloc_test`, `mocktail` |

## Documentation

| Guide | What it covers |
|-------|----------------|
| [Getting Started](docs/GETTING-STARTED.md) | Install, run, common problems |
| [Architecture](docs/ARCHITECTURE.md) | Layers, data flow, database, house rules |
| [Development](docs/DEVELOPMENT.md) | Commands, adding a feature, translations |
| [Testing](docs/TESTING.md) | Running and writing tests |
| [Configuration](docs/CONFIGURATION.md) | Build settings, stored preferences, CI |

## Roadmap

| Phase | Delivers | Status |
|:-----:|----------|--------|
| 1 | Foundation | Done |
| 2 | Tasks | Done |
| 3 | Finances | Done |
| 4 | Notifications and backup | Built, phone checks pending |
| 5 | App lock and settings | In progress |
| 6 | Interface | Next |

Details are in [.planning/ROADMAP.md](.planning/ROADMAP.md).

## Contributing

Issues and ideas are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) before
opening a pull request, and report security problems privately as described in
[SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE) © [lizzyman04](https://github.com/lizzyman04)
