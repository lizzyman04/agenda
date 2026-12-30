# presentation/tasks/form/widgets

The fields of the task form, by group.

## Responsibility

Render fields and route every change back to the screen. Nothing here owns
a controller or calls a cubit — `TaskFormScreen` owns both.

## Files

| File | Lines | Role |
|------|------:|------|
| `form_primitives.dart` | 129 | `FormHeading`, `FormInput` and `ChoicePills` — the shared pieces of this form |
| `task_form_fields.dart` | 97 | The scrollable body: puts the groups below in order |
| `title_type_fields.dart` | 53 | Title, and task or project; a subtask has no choice |
| `gtd_guide_card.dart` | 34 | Opens the GTD guide |
| `due_fields.dart` | 100 | Today, tomorrow, a chosen date or none, and the time |
| `matrix_fields.dart` | 63 | Urgent, important and the quadrant they lead to |
| `more_fields.dart` | 76 | Behind "More options": priority, recurrence, description, GTD context and waiting-for |
| `link_fields.dart` | 73 | What the task belongs to: a project, and a goal or debt |
| `project_sheet.dart` | 61 | `ProjectSheet` — pop-returning picker of the open projects |
| `finance_link_sheet.dart` | 126 | `FinanceLinkSheet` + `FinanceLinkSelection` — pop-returning goal/debt picker with a "no link" option |

## Conventions in this slice

- **No controllers, no cubits, no `Navigator` state.** Every widget takes
  data plus callbacks; `finance_link_sheet.dart` resolves purely through
  `Navigator.pop(FinanceLinkSelection?)`.
- **Changes are routed through one callback.** Field groups mutate nothing
  directly — they hand a mutation to `onModelChanged`, which the screen
  wraps in `setState`. This is why the model can stay a plain mutable class.
- **Not a lazy list.** The body is a scrolled `Column`, so the title still
  validates when it is off screen.

## Upstream dependencies

`domain/tasks/` (`Priority`, `SizeCategory`, `ItemType`) ·
`domain/finance/` (`SavingsGoal`, `Debt` for the link sheet) ·
`../task_form_fields_model.dart` · `../task_form_pickers.dart` ·
`generated/l10n/`.
