# AGENDA

## What This Is

A private mobile app for Android and iOS that brings tasks and personal finances together. It combines the Eisenhower Matrix, the 1-3-5 Rule and GTD with income, expenses, budgets, savings goals and debts. Everything is stored on the user's device: no server, no account.

## Core Value

A user can open AGENDA at any moment and immediately see what needs doing and where their money stands, without an internet connection.

## Requirements

The full list, with ids and status, is in [REQUIREMENTS.md](REQUIREMENTS.md). The phases that deliver them are in [ROADMAP.md](ROADMAP.md).

### Out of Scope

- Cloud sync and any backend: the app is local by design
- User accounts: an optional local PIN only
- Shared tasks: personal use only
- Web and desktop: reminders need a mobile app
- Bank connections: entries are typed by hand

## Constraints

- **Privacy**: No data may leave the device. No analytics, no external crash reporting, no cloud sync
- **Tech stack**: Flutter, Isar Community, BLoC/Cubit and GetIt. Decided, not up for debate
- **Platform**: Android and iOS only
- **Connectivity**: Fully functional offline; no feature may need the internet
- **Language**: Code in English; UI in PT-BR with an EN switch

## Key Decisions

| Decision | Why |
|----------|-----|
| Local only, with export and import | Privacy first, and a simpler app |
| `isar_community` as the database | Maintained fork of `isar`, which was abandoned in April 2023 |
| Cubits for state | Screens stay thin and logic is easy to test |
| Seven layers with one-way dependencies | Each part can be tested and replaced alone |
| Files up to 150 lines, 10 files per folder, a README per feature folder | Keeps the code readable; checked in CI |
| Eisenhower quadrant computed, never stored | It can never disagree with the urgent and important flags |
| Soft delete through `deletedAt` | Makes the 5-second undo simple and safe |
| Money as integer cents | No rounding errors |
| Totals read every record; only lists are capped | A total must never be silently wrong |
| Schedule rebuilt from local data | Reminders survive reboots, edits and time zone changes |
| Import replaces data in one transaction, after a safety backup | A failed import changes nothing |
| Own PIN keypad, PIN kept only as a salted hash | Full control of the cooldown, nothing readable stored |
| Three tabs: Hoje, Tarefas, Finanças | The day and the money on one first screen |
