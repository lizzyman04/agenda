# application/tasks/today

Owns the **tasks of the current day** shown on Hoje.

## Responsibility

Read the day, combine it with what the user placed in the 1-3-5 planner, and
follow changes. Which task goes in which slot is a domain rule
(`domain/tasks/today_plan.dart`).

## Files

| File | Lines | Role |
|------|------:|------|
| `today_cubit.dart` | 97 | `TodayCubit` — `start`, `usePlan` (planner slots), `reload` (also moves to a new day) |
| `today_state.dart` | 27 | Sealed state family: `TodayLoading`, `TodayLoaded` (day and `TodayPlan`), `TodayError` |

## Conventions in this slice

- **Not the task list.** A search or filter in Tarefas must never hide a task
  from Hoje, so this cubit makes its own queries.
- **Closed date ranges only.** An open range also returns undated tasks, which
  could push today's past the 500-row query limit.
- **The last read wins.** An older, slower read never replaces a newer one.

## Upstream dependencies

`domain/tasks/` (`Item`, `ItemRepository`, `SizeCategory`, `TodayPlan`) ·
`application/tasks/day_planner/` (its state) · `core/failures/`.
