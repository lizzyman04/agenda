# application/tasks

Task-side cubits — everything the productivity half of the app needs in
order to turn `ItemRepository` calls into renderable state.

## Responsibility

Orchestration for tasks, projects, and the day's 1-3-5. No task
business rules: recurrence maths lives in `domain/tasks/recurrence_engine.dart`
and the Eisenhower quadrant is computed on `Item` itself.

## Layout

```
tasks/
├── task_list/    the filtered/searched task list, its filter, and the
│                 recurrence roll-forward on completion
├── project/      one project and its subtask rollup
├── today/        the tasks of the current day, for Hoje and the 1-3-5 view
└── calendar/     the tasks of a day, week, month or year
```

Each leaf directory has its own README with the file/role table.

## Upstream dependencies

`domain/tasks/` (`Item`, `ItemRepository`, `RecurrenceEngine`,
`ItemType`, `EisenhowerQuadrant`) · `core/` (`Result`, `Failure`,
`AppConstants`).
