# Requirements: AGENDA

**Core Value:** A user should be able to open AGENDA at any moment and immediately see what needs doing and where their money stands, without ever needing an internet connection.

## v1 Requirements

### Task Management

- [x] **TASK-01**: User can create projects with a title and optional description
- [x] **TASK-02**: User can create subtasks within a project
- [x] **TASK-03**: User can create standalone tasks with title, due date, and time
- [x] **TASK-04**: User can edit any task or project
- [x] **TASK-05**: User can delete tasks with a 5-second undo snackbar (soft delete)
- [x] **TASK-06**: User can mark tasks as complete
- [x] **TASK-07**: User can classify tasks using the Eisenhower Matrix (urgent/important quadrants)
- [x] **TASK-08**: User can plan their day using the 1-3-5 Rule (1 big + 3 medium + 5 small tasks)
- [x] **TASK-09**: User can tag tasks with GTD attributes (next action, context, waiting for)
- [x] **TASK-10**: User can create recurring tasks (daily, weekly, monthly, custom interval)
- [x] **TASK-11**: User can search tasks by keyword
- [x] **TASK-12**: User can filter tasks by project, Eisenhower quadrant, GTD context, or due date

### Finance Management

- [x] **FIN-01**: User can log income transactions with amount, category, date, and optional note
- [x] **FIN-02**: User can log expense transactions with amount, category, date, and optional note
- [x] **FIN-03**: User can edit and delete transactions
- [x] **FIN-04**: User can set a monthly budget limit per expense category
- [x] **FIN-05**: User can define savings goals with target amount and optional deadline
- [x] **FIN-06**: User can track savings goal progress (amount saved vs. target)
- [x] **FIN-07**: User can log debts with direction (to pay vs. to receive), amount, and due date
- [x] **FIN-08**: User can log recurring payments (subscriptions and bills) with amount and cycle
- [x] **FIN-09**: User can view a dashboard with current balance and net worth overview
- [x] **FIN-10**: User can view spending summary charts — monthly breakdown by category (pie and bar)
- [x] **FIN-11**: User can record full or partial payments of a debt and mark a recurring payment as paid, see each payment and whether it was on time, and have the transaction created with it
- [x] **FIN-12**: A recurring entry is an income or a bill and keeps its history: expected and actual amount, date, and the change from the time before
- [x] **FIN-13**: On the day, Hoje asks about each entry: settled, another amount with the rest pending or forgiven, or not yet
- [x] **FIN-14**: Finanças shows the net worth estimated for the end of the month
- [x] **FIN-15**: The currency can be a symbol or a code, before or after the amount

### Notifications

- [x] **NOTF-01**: App sends task reminders 30 minutes before the due time and again at that time; a date-only task gets one at the briefing time
- [x] **NOTF-02**: App sends a daily morning briefing with tasks due that day
- [x] **NOTF-03**: App sends budget alerts when spending reaches 80% and 100% of a category limit
- [x] **NOTF-04**: App sends reminders for recurring tasks before they are due
- [x] **NOTF-05**: App sends overdue debt reminders when a debt is approaching its due date
- [x] **NOTF-06**: App sends goal progress alerts when a savings goal is off track
- [x] **NOTF-07**: App sends recurring payment reminders before a bill is due
- [x] **NOTF-08**: App sends motivational quote notifications (default OFF; user-configurable frequency and time, or random; each quote suits the hour, weekday, part of the month and season)
- [x] **NOTF-09**: User can toggle each notification type independently in Settings
- [x] **NOTF-10**: Notifications respect quiet hours (default 10pm–7am; user-configurable); a task with a time still rings at that time
- [x] **NOTF-11**: All scheduled notifications are rescheduled automatically after device reboot

### Data & Privacy

- [x] **DATA-01**: All data is stored locally on the device using Isar; no data is transmitted externally
- [x] **DATA-02**: User can export all data as a JSON backup file
- [x] **DATA-03**: User can export all data as a CSV backup file
- [x] **DATA-04**: User can import data from a JSON or CSV backup file (with pre-import safety backup and atomic transaction)
- [ ] **DATA-05**: User can set an optional PIN to lock access to the app on cold start
- [ ] **DATA-06**: User can unlock the app using biometrics (Face ID or fingerprint) when PIN is enabled

### Experience

- [x] **UX-01**: App supports English and Portuguese (user-toggled in Settings)
- [x] **UX-02**: App is fully functional offline — no feature requires internet access
- [x] **UX-03**: App displays a privacy statement on first launch ("Your data never leaves this device")
- [x] **UX-04**: All screens display meaningful empty states with action prompts when no data exists
- [x] **UX-05**: The app opens on Hoje, which shows the day's tasks, the balance and what is due on one screen
- [x] **UX-06**: The app has three tabs (Hoje, Tarefas, Finanças); every other section opens from one of them
- [x] **UX-07**: User can choose light, dark or system appearance
- [x] **UX-08**: User can hide balances
- [x] **UX-09**: User can move a task between Eisenhower quadrants, with undo
- [x] **UX-11**: The user sees tasks on a calendar: by hour, by part of the day and weekday, by month and by year
- [x] **UX-12**: A first tour shows the three tabs and asks for the notification permission
- [x] **UX-13**: A feature the user has not tried is introduced, at most one every seven days, and this can be switched off
- [x] **UX-10**: The app opens with a motivational quote, at most once a day, and it can be switched off

## v2 Requirements

### Notifications

- **NOTF-V2-01**: User can snooze a task reminder (15 min / 1 hr / tomorrow)

### Finance

- **FIN-V2-01**: User can toggle budget rollover per category (unused balance carries to next month)
- **FIN-V2-03**: App learns from recorded payments how the user keeps to due dates, says it in plain sentences and times reminders to match
- **FIN-V2-02**: App supports multiple currencies with per-account currency selection

### Tasks

- **TASK-V2-01**: User can input tasks using natural language ("Buy groceries tomorrow at 5pm")

### Sync

- **SYNC-V2-01**: User can opt in to cloud sync across devices (with end-to-end encryption)

## Out of Scope

| Feature | Reason |
|---------|--------|
| Cloud sync / backend server | Privacy-first; MVP is local-only by design. v2 candidate only if E2E encrypted. |
| User accounts / authentication | No accounts exist; optional local PIN only |
| Collaboration / shared tasks | Personal use only |
| Web app | Reminders need a mobile app |
| Bank integrations / open finance | Manual entry only; API integrations raise privacy concerns |
| Multi-currency UI | Data model supports currency code storage; UI deferred to v2 |
| Natural language task input | v2 — NLP complexity not justified for MVP |
| Budget rollover toggle | v2 — differentiator, not MVP blocker |
| Snooze on notifications | v2 — basic reminders sufficient for MVP |

## Traceability

| Requirement | Phase | Status |
|-------------|-------|--------|
| DATA-01 | Phase 1: Foundation | Complete |
| UX-02 | Phase 1: Foundation | Complete |
| TASK-01 | Phase 2: Tasks | Complete |
| TASK-02 | Phase 2: Tasks | Complete |
| TASK-03 | Phase 2: Tasks | Complete |
| TASK-04 | Phase 2: Tasks | Complete |
| TASK-05 | Phase 2: Tasks | Complete |
| TASK-06 | Phase 2: Tasks | Complete |
| TASK-07 | Phase 2: Tasks | Complete |
| TASK-08 | Phase 2: Tasks | Complete |
| TASK-09 | Phase 2: Tasks | Complete |
| TASK-10 | Phase 2: Tasks | Complete |
| TASK-11 | Phase 2: Tasks | Complete |
| TASK-12 | Phase 2: Tasks | Complete |
| FIN-01 | Phase 3: Finances | Complete |
| FIN-02 | Phase 3: Finances | Complete |
| FIN-03 | Phase 3: Finances | Complete |
| FIN-04 | Phase 3: Finances | Complete |
| FIN-05 | Phase 3: Finances | Complete |
| FIN-06 | Phase 3: Finances | Complete |
| FIN-07 | Phase 3: Finances | Complete |
| FIN-08 | Phase 3: Finances | Complete |
| FIN-09 | Phase 3: Finances | Complete |
| FIN-10 | Phase 3: Finances | Complete |
| FIN-11 | Phase 3: Finances | Complete |
| FIN-12 | Phase 10: Recurring income and estimate | Built, phone checks pending |
| FIN-13 | Phase 10: Recurring income and estimate | Built, phone checks pending |
| FIN-14 | Phase 10: Recurring income and estimate | Built, phone checks pending |
| FIN-15 | Phase 10: Recurring income and estimate | Built, phone checks pending |
| UX-04 | Phase 3: Finances | Complete |
| NOTF-01 | Phase 4: Notifications and Backup | Built, phone checks pending |
| NOTF-02 | Phase 4: Notifications and Backup | Built, phone checks pending |
| NOTF-03 | Phase 4: Notifications and Backup | Built, phone checks pending |
| NOTF-04 | Phase 4: Notifications and Backup | Built, phone checks pending |
| NOTF-05 | Phase 4: Notifications and Backup | Built, phone checks pending |
| NOTF-06 | Phase 4: Notifications and Backup | Built, phone checks pending |
| NOTF-07 | Phase 4: Notifications and Backup | Built, phone checks pending |
| NOTF-08 | Phase 4: Notifications and Backup | Built, phone checks pending |
| NOTF-09 | Phase 4: Notifications and Backup | Built, phone checks pending |
| NOTF-10 | Phase 4: Notifications and Backup | Built, phone checks pending |
| NOTF-11 | Phase 4: Notifications and Backup | Built, phone checks pending |
| DATA-02 | Phase 4: Notifications and Backup | Built, phone checks pending |
| DATA-03 | Phase 4: Notifications and Backup | Built, phone checks pending |
| DATA-04 | Phase 4: Notifications and Backup | Built, phone checks pending |
| DATA-05 | Phase 5: App Lock and Settings | In Progress |
| DATA-06 | Phase 5: App Lock and Settings | In Progress |
| UX-01 | Phase 5: App Lock and Settings | Complete |
| UX-03 | Phase 5: App Lock and Settings | Complete |
| UX-05 | Phase 6: Interface | Complete |
| UX-06 | Phase 6: Interface | Complete |
| UX-07 | Phase 6: Interface | Complete |
| UX-08 | Phase 6: Interface | Complete |
| UX-09 | Phase 6: Interface | Complete |
| UX-10 | Phase 6: Interface | Complete |
| UX-11 | Phase 7: Calendar | Built, phone checks pending |
| UX-12 | Phase 9: Feature introductions | Built, phone checks pending |
| UX-13 | Phase 9: Feature introductions | Built, phone checks pending |

**Coverage:** 52 v1 requirements, all mapped to a phase.
