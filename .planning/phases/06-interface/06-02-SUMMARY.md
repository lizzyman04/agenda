---
phase: 06-interface
plan: 02
status: complete
requirements: [UX-05, UX-06]
---

# 06-02: Hoje, Tarefas, Finanças

| Part | Where |
|------|-------|
| Which tasks belong to the day, and in which slot | `TodayPlan`, `TodayCubit` |
| Hoje | `lib/presentation/today/` |
| Tarefas with four views | `tasks_screen.dart`, `ViewSwitcher` |
| Finance overview and section pages | `finance_overview_screen.dart`, `finance_section_screen.dart` |
| Tabs, add button, routing | `lib/presentation/shell/`, `tap_navigator.dart` |

**Decisions**
- Hoje reads its own tasks, so a search or filter in Tarefas cannot hide one.
- An overdue payment stays on Hoje, marked as overdue, until its date moves on.
- A finished recurring task cannot be reopened from Hoje: its next date already exists.
- The GTD filter shows as a chip above every view, also when nothing matches.

**Tests:** full suite, 1355 passed; two more for the filter chip, added after it, passed with the task and app tests. Layout is checked at 375 x 780 without scrolling, and at 320 px with 200% text in light, dark and every language.

**Left for later plans:** hiding balances (06-03); the inside of the matrix (06-04), of the list and 1-3-5 (06-05) and of the finance lists (06-06). Slots chosen in the planner are still kept only while the app is open.
