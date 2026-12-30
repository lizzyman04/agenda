# presentation/tasks/widgets/detail

The body of the task detail page.

## Responsibility

Render one `Item`. Completing and editing are callbacks the screen supplies.

## Files

| File | Lines | Role |
|------|------:|------|
| `task_detail_body.dart` | 128 | `TaskDetailBody` — the task as a block with its check, its classification, a card with dates and GTD, and the description |
| `detail_row.dart` | 89 | `DetailCard`, `DetailRow` (icon, label, value) and `DetailPill` |
| `project_row.dart` | 37 | `ProjectRow` — the name of the project a task belongs to |
| `finance_link_row.dart` | 56 | `FinanceLinkRow` — the name of the linked goal or debt; reads it once through `loadFinanceLinks` |

## Conventions in this slice

- **Only what the task has.** Context, waiting-for, link and description
  appear when they are set; date and recurrence always do.
- **Presentational.** `FinanceLinkRow` and `ProjectRow` are the exceptions: an `Item` holds
  only the id of the goal or debt, so the row reads the title.

## Upstream dependencies

`domain/tasks/` · `domain/finance/` (repositories, for the linked title) ·
`presentation/today/widgets/` (`TaskBlock`) · `generated/l10n/`.
