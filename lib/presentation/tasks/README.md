# presentation/tasks

Presentation slice for the **productivity half** of the app: the task
list, task detail, projects, the Eisenhower matrix, the 1-3-5 view,
the GTD view, and the create/edit form.

## Responsibility

Rendering and interaction for tasks only. Task rules live in
`domain/tasks/`; orchestration lives in `application/tasks/`.

## Layout

```
tasks/
├── screens/   route-level widgets; each owns (or reads) a cubit
├── widgets/   presentation-only pieces shared across those screens
│   └── detail/  the task detail screen's cards and chips
├── calendar/  the calendar: day, week, month and year
├── tasks_view.dart  the view shown in the tab, shared so an introduction can open one
├── task_routes.dart  opens the form, a task or a project from any tab
├── task_actions.dart  completes, undoes, and fills a 1-3-5 slot from any tab
├── task_delete.dart  asks, deletes a task or project, and offers undo
└── form/      the create/edit form and its GTD clarification guide —
                a self-contained sub-slice with its own README
```

Every subdirectory has its own README with a file/role table.

## Conventions in this slice

- **Screens own cubits; widgets never do.** Widgets take `Item`s and
  callbacks.
- **Cards render nothing when they have nothing to show**, so callers can
  place them unconditionally in a `Column` instead of branching.
- **The form is a sub-slice, not a screen.** It has its own layout rules
  (see `form/README.md`) because the GTD guide is large enough to warrant
  them.

## Upstream dependencies

`application/tasks/` (`TaskListCubit`, `ProjectCubit`, `TodayCubit`
and their states) · `domain/tasks/` (`Item`, `Priority`, `SizeCategory`,
`ItemType`, `EisenhowerQuadrant`) · `domain/finance/` (goal/debt linking) · `generated/l10n/` ·
`config/di/injection.dart`.
