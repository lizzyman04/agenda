# Roadmap: AGENDA

## Overview

Six phases, executed in order. The foundation comes first, then the two halves of the app, then the services that serve both, and last the interface that brings it all together.

## Phases

- [x] **Phase 1: Foundation** - Layers, database, dependency injection, two languages, house rules in CI
- [x] **Phase 2: Tasks** - Projects, subtasks, Eisenhower, 1-3-5, GTD, recurrence, search and filters
- [x] **Phase 3: Finances** - Transactions, budgets, goals, debts, recurring payments, dashboard
- [ ] **Phase 4: Notifications and Backup** - Every reminder and alert, JSON and CSV export and import
- [ ] **Phase 5: App Lock and Settings** - PIN and biometric lock, Settings, privacy statement
- [x] **Phase 6: Interface** - The AGENDA design system, three tabs, light and dark
- [x] **Phase 7: Calendar** - Tasks by hour, by part of the day and weekday, by month and by year
- [x] **Phase 8: Guides** - Practical tutorials with pictures at /guide/ on the site
- [x] **Phase 9: Feature introductions** - A first tour, then one unused feature a week
- [x] **Phase 10: Recurring income and estimate** - Income that comes back, its history, and the month's estimated net worth

## Phase Details

### Phase 1: Foundation

**Goal**: A runnable app with its layers, database, dependency injection, two languages and offline guarantee in place
**Depends on**: Nothing
**Requirements**: DATA-01, UX-02
**Success Criteria** (what must be TRUE):

  1. The app launches on Android and iOS and makes no network call
  2. The database opens with a stored schema version, and migrations run once and in order
  3. A repository implementation can be replaced by changing only its registration
  4. PT and EN have the same keys, and PT is the default
  5. No source file exceeds 150 lines, no folder holds more than 10 source files, every feature folder has a README, and CI checks all three

**Plans**: 1/1 complete

Plans:

- [x] 01-01-PLAN.md — Foundation

### Phase 2: Tasks

**Goal**: Users can manage their whole task workload, stored on the device
**Depends on**: Phase 1
**Requirements**: TASK-01, TASK-02, TASK-03, TASK-04, TASK-05, TASK-06, TASK-07, TASK-08, TASK-09, TASK-10, TASK-11, TASK-12
**Success Criteria** (what must be TRUE):

  1. User can create a project with subtasks and see its progress
  2. User can create, edit and delete a task, and undo the deletion for 5 seconds
  3. User can sort tasks into Eisenhower quadrants and plan a day with the 1-3-5 Rule
  4. User can add GTD attributes and create tasks that repeat
  5. Search and filters update the list at once

**Plans**: 1/1 complete

Plans:

- [x] 02-01-PLAN.md — Tasks

### Phase 3: Finances

**Goal**: Users can track their money and see where it stands on one dashboard
**Depends on**: Phase 2
**Requirements**: FIN-01, FIN-02, FIN-03, FIN-04, FIN-05, FIN-06, FIN-07, FIN-08, FIN-09, FIN-10, UX-04
**Success Criteria** (what must be TRUE):

  1. User can log, edit and delete income and expenses, and the balance follows at once
  2. User can set a monthly limit per category and see spending against it
  3. User can create a savings goal, contribute to it and see its progress
  4. User can log debts and recurring payments
  5. The dashboard shows balance, net worth and monthly spending by category, and every empty list offers an action

**Plans**: 1/1 complete

Plans:

- [x] 03-01-PLAN.md — Finances

### Phase 4: Notifications and Backup

**Goal**: Reminders arrive when they should, and users can save and restore all their data
**Depends on**: Phase 3
**Requirements**: NOTF-01, NOTF-02, NOTF-03, NOTF-04, NOTF-05, NOTF-06, NOTF-07, NOTF-08, NOTF-09, NOTF-10, NOTF-11, DATA-02, DATA-03, DATA-04
**Success Criteria** (what must be TRUE):

  1. Every reminder and alert arrives at the expected time on Android and iOS
  2. A reboot does not cancel pending reminders
  3. Quotes are off by default, and every kind respects quiet hours
  4. JSON and CSV exports contain every record type
  5. An import shows a preview, saves a safety backup and either completes or changes nothing

**Plans**: 1/1 complete; 7 of 10 phone checks remain in `04-UAT.md`

Plans:

- [x] 04-01-PLAN.md — Notifications and Backup

### Phase 5: App Lock and Settings

**Goal**: Users can protect the app with a PIN and biometrics, and find every preference on one screen
**Depends on**: Phase 4
**Requirements**: DATA-05, DATA-06, UX-01, UX-03
**Success Criteria** (what must be TRUE):

  1. With a PIN set, the lock screen shows before any content on every cold start and after the timeout
  2. User can unlock with biometrics, and the app switcher never shows content
  3. Settings holds language, security, notifications, data and about
  4. The privacy statement shows once, on first launch
  5. While the app is locked, nothing behind the lock screen can be seen or used, and a forgotten PIN always needs a fresh device check

**Plans**: 4/4 plans executed; phone checks are in `05-UAT.md`

Plans:

**Wave 1**

- [x] 05-01-PLAN.md — App lock, Settings and privacy statement

**Wave 2**

- [x] 05-02-PLAN.md — Every lock starts fresh: a new lock screen after each timeout, and a corrupted flag locks the app
- [x] 05-03-PLAN.md — Forgot PIN with biometric unlock off asks for the device PIN, pattern or password only

**Wave 3**

- [x] 05-04-PLAN.md — Nothing from the app reaches the lock screen, and cancelling PIN setup changes nothing

### Phase 6: Interface

**Goal**: Every screen uses the AGENDA design, in light and dark, with the day and the money together on the first screen
**Depends on**: Phase 5
**Requirements**: UX-05, UX-06, UX-07, UX-08, UX-09, UX-10
**UI hint**: yes
**Canonical refs**:

- `.planning/sketches/001-agenda/` — the design of the app, with its decisions in the README
- `.planning/sketches/themes/agenda.css` — design tokens, the source for the Flutter theme

**Success Criteria** (what must be TRUE):

  1. Hoje shows the balance, what is due today and the day's 1-3-5 tasks without scrolling on a 375 x 780 screen at default text size
  2. The app has three tabs; Matriz, 1-3-5 and GTD are views inside Tarefas, finance sections open from one overview, and every notification tap lands on the right screen
  3. The matrix shows both axes and a count per quadrant, opens one quadrant at full width, and moves a task by hold-and-drag or by a "Mover" button, with undo
  4. User can choose light, dark or system appearance and can hide balances; both choices survive a restart
  5. Colours, type, shapes and motion come from one theme, with fonts bundled in the app
  6. All screens work in PT and EN, at 320 px width and 200% text, with 44 px touch targets and reduced motion respected
  7. The full test suite passes and the lock guarantees of Phase 5 still hold

**Plans**: 8/8 plans executed

Plans:

- [x] 06-01-PLAN.md — Theme, fonts and the appearance setting
- [x] 06-02-PLAN.md — Three tabs, Hoje, task views, finance overview, notification routing
- [x] 06-03-PLAN.md — Hiding balances
- [x] 06-04-PLAN.md — Matriz with drag, "Mover" and undo
- [x] 06-05-PLAN.md — Task list, 1-3-5, GTD, detail, forms and project
- [x] 06-06-PLAN.md — Finance screens and forms
- [x] 06-07-PLAN.md — Settings, lock, welcome, notifications and backup
- [x] 06-08-PLAN.md — Whole-app check: small screens, large text, touch targets, both languages

### Phase 7: Calendar

**Goal**: The user sees when things happen, from one day to the whole year
**Source**: closed-test feedback, 2026-12-30
**Success Criteria**:

  1. Day: the hours of the day with timed tasks in their place and date-only tasks above
  2. Week: morning, afternoon and evening against the seven weekdays
  3. Month: every day with a mark of what is due; tapping a day opens it
  4. Year: a summary of the twelve months; tapping a month opens it
  5. A task can be added from an empty hour or day, with date and time filled in

### Phase 8: Guides

**Goal**: A new user learns to use AGENDA well without asking anyone
**Source**: closed-test feedback, 2026-12-30
**Success Criteria**:

  1. `/guide/` lists the guides in both languages, and the app links to it from Settings
  2. Each guide is a complete walkthrough of one question with real screenshots: neither a short answer nor a long manual

**Status**: Complete, ten guides in both languages

### Phase 9: Feature introductions

**Goal**: The user discovers the whole app little by little
**Source**: closed-test feedback, 2026-12-30
**Success Criteria**:

  1. A short tour on the first launch, including the notification permission
  2. A feature that has not been used is introduced, at most one every 7 days, until all have been used
  3. What was used is counted on the device only and never leaves it

### Phase 10: Recurring income and estimate

**Goal**: The user knows what they have now and what they should have at the end of the month
**Source**: the owner, 2026-12-30
**Success Criteria**:

  1. A recurring entry is an income or an expense, and existing ones stay expenses
  2. Each entry keeps its own history: expected and actual amount, date, and the change from the time before
  3. Finanças shows the current net worth and the estimate for the month, from what is still to come in and go out
  4. What is due shows from the first minute of the day
  5. What is due can be confirmed, put off, or settled in part with the rest pending or forgiven
  6. The currency can be written as a symbol or a code, before or after the amount

**Status**: Complete, checked on the phone on 2026-12-31

## Before Release

Known points to settle before the public release, in no fixed phase:

- Closed test: 12 testers opted in for 14 days in a row, then the production request

## Progress

| Phase | Plans Complete | Status |
|-------|----------------|--------|
| 1. Foundation | 1/1 | Complete |
| 2. Tasks | 1/1 | Complete |
| 3. Finances | 1/1 | Complete |
| 4. Notifications and Backup | 1/1 | Phone checks pending |
| 5. App Lock and Settings | 4/4 | Phone checks pending |
| 6. Interface | 8/8 | Complete |
| 7. Calendar | - | Phone checks pending |
| 8. Guides | 0/0 | Not started |
| 9. Feature introductions | - | Phone checks pending |
| 10. Recurring income and estimate | 0/0 | Not started |
