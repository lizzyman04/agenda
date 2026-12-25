# presentation/tasks/screens

The Tarefas tab with its four views, and the task and project pages.

## Responsibility

Own the cubit (or read the one provided above them), wire state to the
widgets in `../widgets/`, and handle navigation. No layout primitives and
no business rules live here.

## Files

| File | Lines | Role |
|------|------:|------|
| `tasks_screen.dart` | 111 | The Tarefas tab: title, `ViewSwitcher`, and the list, matrix, 1-3-5 and GTD views; a chip above them shows the GTD context in use and removes it |
| `task_list_screen.dart` | 81 | The Lista view: search field, the list, and the 5-second undo `SnackBar` for `TaskListWithPendingUndo`. |
| `task_detail_screen.dart` | 107 | One task, read-only, composed from `../widgets/detail/` |
| `project_screen.dart` | 115 | A project's subtasks with a completion progress bar and an add-subtask FAB; `projectId` comes from the route path parameter |
| `day_planner_screen.dart` | 118 | 1-3-5 planner: three `SlotSection`s driven by `DayPlannerCubit`, plus the over-capacity warning banner |
| `eisenhower_screen.dart` | 90 | 2x2 matrix board; partitions `TaskListCubit`'s items by `Item.eisenhowerQuadrant` |
| `gtd_filter_screen.dart` | 132 | Lists the distinct GTD context tags from `ItemRepository` and filters the task list by one (TASK-09), then calls `onDone` to show the list. With no contexts it renders the shared `AppEmptyState` (`label_outline`, `noGtdContexts`, `gtdEmptyBody`, no CTA) |

## Conventions in this slice

- **The screen owns the cubit, the widget owns nothing.** Every file in
  `../widgets/` receives data and callbacks from here.
- **Snackbars are driven by state, not by the tap handler.** The undo
  snackbar is raised from the `TaskListWithPendingUndo` state so it
  survives a rebuild and cannot be shown twice for one delete.
- **Quadrant partitioning is a read of the domain, not a rule.**
  `EisenhowerScreen` reads `Item.eisenhowerQuadrant`; it never recomputes
  urgency/importance itself.

## Upstream dependencies

`application/tasks/` (all three cubits and their states) ·
`domain/tasks/` (`Item`, `ItemType`, `EisenhowerQuadrant`,
`ItemRepository`) · `../widgets/` · `../form/` (navigation target) ·
`presentation/shared/widgets/` (`AppEmptyState`) · `generated/l10n/` ·
`config/di/injection.dart`.
