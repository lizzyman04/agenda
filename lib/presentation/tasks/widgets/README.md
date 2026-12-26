# presentation/tasks/widgets

Presentation-only pieces shared across the task screens: cards, list
chrome, and the two bottom sheets.

## Responsibility

Render what they are given. Nothing here reads a repository or constructs a
cubit; `TaskListView` is the single exception and only in the sense that it
forwards user actions to the `TaskListCubit` the screen already provided.

## Layout

```
widgets/
├── (this directory)  cards, list chrome, sheets shared by several screens
├── matrix/           the Eisenhower matrix
└── detail/           the task detail screen's own cards and chips
```

## Files

| File | Lines | Role |
|------|------:|------|
| `task_card.dart` | 80 | One task in a list: check, title, date and time; a swipe (or a screen reader action) deletes it |
| `due_text.dart` | 18 | `dueText` — the due date and time in the app language |
| `task_list_view.dart` | 139 | `TaskListEmptyState` (UX-04), `TaskSearchBar`, `TaskListView` (tasks grouped by when they are due) and `TaskGroupTitle` |
| `task_check.dart` | 73 | The round check of a task, and `shapeDuration` (zero with reduced motion) |
| `priority_name.dart` | 12 | `priorityName` — the name of a priority in the app language |
| `pick_task_sheet.dart` | 88 | `showPickTaskSheet` — an open task or a new one for a free 1-3-5 slot |
| `add_subtask_sheet.dart` | 83 | Bottom sheet for adding a subtask to a project; owns its own `TextEditingController` |
| `project_header.dart` | 59 | The project block: title, date, description and progress |

## Conventions in this slice

- **Sheets own their controllers.** `AddSubtaskSheet` is the reference
  implementation of the correct controller lifecycle: created in the
  `State`, disposed by the framework after the field unmounts.
- **Small related widgets share a file.** `task_list_view.dart`
  holds types that are never useful apart — grouping keeps the directory under the ten-file cap
  without inventing single-widget files.
- **Colour and label decisions read from the domain**, not from local
  conditionals — quadrant labels come from `EisenhowerQuadrant`.

## Upstream dependencies

`presentation/shared/widgets/` (`AppEmptyState`) ·
`application/tasks/task_list/` (`TaskListCubit`) · `domain/tasks/`
(`Item`, `ItemType`, `EisenhowerQuadrant`) · `generated/l10n/`.
