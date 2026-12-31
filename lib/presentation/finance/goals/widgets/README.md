# presentation/finance/goals/widgets

Presentation-only pieces of the savings-goals slice: the detail body, the
progress header, the contribution list, and the two modals.

## Responsibility

Render goals. Nothing here owns a cubit; progress arithmetic lives in
`domain/finance/goal/savings_goal.dart` and orchestration in
`application/finance/goal/goal_cubit.dart`.

## Files

| File | Lines | Role |
|------|------:|------|
| `goal_detail_body.dart` | 79 | Progress, date, what is left and the contributions |
| `goal_plan_card.dart` | 67 | How to reach a goal in time: income and bills before the deadline, and what is missing |
| `goals_summary.dart` | 50 | All goals together: saved, left, reached and the monthly pace, from `goals_progress.dart` |
| `goal_progress_card.dart` | 106 | A goal as a block of colour; `large` shows the percentage on its own page |
| `contribution_history_list.dart` | 44 | The contributions of a goal, newest first |
| `add_contribution_sheet.dart` | 69 | Bottom sheet that builds a `SavingsGoalContribution`; owns and disposes its own controllers |
| `delete_goal_dialog.dart` | 43 | Confirmation dialog before soft delete |

## Conventions in this slice

- **Sheets and dialogs own their controllers**, and pop a value rather
  than calling a cubit. The reason is in `../README.md`; the regression
  test is `test/presentation/finance/goal_contribution_sheet_test.dart`.
- **Widgets take domain objects and callbacks**, so each renders in
  isolation and in a widget test.
- **Percentages are read, not recomputed.** The progress card renders what
  `SavingsGoal` and `GoalCubit` already computed.

## Upstream dependencies

`domain/finance/goal/` (`SavingsGoal`, `SavingsGoalContribution`) ·
`core/utils/amount_formatter.dart` · `generated/l10n/`.
