# presentation/tasks/screens

The Tarefas tab with its four views, and the task and project pages.

## Responsibility

Own the cubit (or read the one provided above them), wire state to the
widgets in `../widgets/`, and handle navigation. No layout primitives and
no business rules live here.

## Files

| File | Lines | Role |
|------|------:|------|
| `tasks_screen.dart` | 93 | The Tarefas tab: title, `ViewSwitcher`, and the list, matrix, 1-3-5 and GTD views; leaving the list clears its search |
| `task_list_screen.dart` | 84 | The Lista view: search field, the list, and the 5-second undo `SnackBar` for `TaskListWithPendingUndo`. |
| `task_detail_screen.dart` | 107 | One task, read-only, composed from `../widgets/detail/` |
| `project_screen.dart` | 115 | A project's subtasks with a completion progress bar and an add-subtask FAB; `projectId` comes from the route path parameter |
| `day_planner_screen.dart` | 36 | The 1-3-5 view: the same `TodayBoard` as Hoje |
| `eisenhower_screen.dart` | 96 | The Matriz view: which quadrant is open, moving a task and undoing it |
| `gtd_screen.dart` | 94 | The GTD view: tasks by context, then what waits on someone; chips narrow it to one context (TASK-09) |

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

`application/tasks/` (the cubits and their states) · `presentation/today/widgets/`
(`TodayBoard`) ·
`domain/tasks/` (`Item`, `ItemType`, `EisenhowerQuadrant`,
`ItemRepository`) · `../widgets/` · `../form/` (navigation target) ·
`presentation/shared/widgets/` (`AppEmptyState`) · `generated/l10n/` ·
`config/di/injection.dart`.
