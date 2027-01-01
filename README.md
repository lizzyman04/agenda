<div align="center">

<a href="https://lizzyman04.com/agenda/"><img src="landing/assets/img/agenda.png" alt="AGENDA" width="440"></a>

### Your tasks and your money, together.

A private, offline planner for Android and iOS.

[![CI](https://img.shields.io/github/actions/workflow/status/lizzyman04/agenda/ci.yml?branch=main&style=flat-square&label=CI)](https://github.com/lizzyman04/agenda/actions/workflows/ci.yml)
[![Flutter](https://img.shields.io/badge/Flutter-3.41.4-0366ff?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev)
[![Platforms](https://img.shields.io/badge/Android%20%7C%20iOS-0366ff?style=flat-square)](#getting-started)
[![Privacy](https://img.shields.io/badge/100%25-offline-0366ff?style=flat-square)](#privacy)
[![License](https://img.shields.io/badge/license-MIT-0366ff?style=flat-square)](LICENSE)

**[Google Play](https://play.google.com/store/apps/details?id=com.lizzyman04.agenda)** &nbsp;·&nbsp;
[Try the demo](https://lizzyman04.com/agenda/demo/) &nbsp;·&nbsp;
[Website](https://lizzyman04.com/agenda/) &nbsp;·&nbsp;
[Documentation](#documentation) &nbsp;·&nbsp;
[Contributing](CONTRIBUTING.md)

<br>

<img src="landing/assets/img/screens/today-en.webp" alt="Today: the balance, the big task and the smaller ones" width="30%">
&nbsp;
<img src="landing/assets/img/screens/matrix-en.webp" alt="Tasks: the Eisenhower Matrix with a count per quadrant" width="30%">
&nbsp;
<img src="landing/assets/img/screens/finance-en.webp" alt="Finance: the balance and spending by category" width="30%">

<sub><b>Today</b>, <b>Tasks</b> and <b>Finance</b>, with sample data</sub>

</div>

<br>

Open AGENDA at any moment and see **what needs doing** and **where your money
stands**, without an internet connection.

> [!NOTE]
> AGENDA is in closed testing on [Google Play](https://play.google.com/store/apps/details?id=com.lizzyman04.agenda),
> so the page opens only for testers until the public release. The
> [demo](https://lizzyman04.com/agenda/demo/) works in your browser today.

## Features

<table>
<tr>
<td width="50%" valign="top">

### Tasks

- The day as 1 big, 3 medium and 5 small tasks
- Eisenhower Matrix, moved by drag and drop
- GTD contexts and a step-by-step guide
- Calendar by day, week, month and year
- Projects, subtasks and recurring tasks

</td>
<td width="50%" valign="top">

### Money

- Income and expenses, in the currency you choose
- Wallets, and transfers between them with the bank's fee
- Monthly budgets with alerts
- Savings goals, debts, and recurring income and bills, with a history of what was paid and when
- Net worth now and its estimate for the end of the month
- One tap hides every amount

</td>
</tr>
<tr>
<td width="50%" valign="top">

### Every day

- Reminders with quiet hours
- A motivational quote, once a day
- Light and dark mode
- Portuguese and English

</td>
<td width="50%" valign="top">

### Yours

- PIN lock with fingerprint or face
- Full backup in one JSON file
- Spreadsheets in CSV
- No account, ever

</td>
</tr>
</table>

## Privacy

**Your data never leaves your device.**

- No server, no cloud sync, no analytics and no crash reporting
- No network packages: CI fails if one is added
- No internet permission in the Android release build

Backup files are saved where you choose and are not encrypted.
Read the [privacy policy](https://lizzyman04.com/agenda/privacy/).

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

<details>
<summary><b>Tech stack</b></summary>

<br>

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

</details>

## Documentation

| Guide | What it covers |
|-------|----------------|
| [Getting Started](docs/GETTING-STARTED.md) | Install, run, common problems |
| [Architecture](docs/ARCHITECTURE.md) | Layers, data flow, database, house rules |
| [Development](docs/DEVELOPMENT.md) | Commands, adding a feature, translations |
| [Testing](docs/TESTING.md) | Running and writing tests |
| [Configuration](docs/CONFIGURATION.md) | Build settings, stored preferences, CI |

What comes next is in the [roadmap](.planning/ROADMAP.md).

## Contributing

Issues and ideas are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) before
opening a pull request, and report security problems privately as described in
[SECURITY.md](SECURITY.md).

<div align="center">
<br>

<img src="landing/assets/img/agenda-logo.svg" alt="" width="40">

<sub><a href="LICENSE">MIT</a> © <a href="https://github.com/lizzyman04">lizzyman04</a></sub>

</div>
