# application/tasks/today

Owns the **tasks of the current day** shown on Hoje and in the 1-3-5 view.

## Responsibility

Read the day and follow changes. A slot is the size saved on the task, so it
survives a restart. Which task goes in which slot is a domain rule
(`domain/tasks/today_plan.dart`).

## Files

| File | Lines | Role |
|------|------:|------|
| `today_cubit.dart` | 102 | `TodayCubit` — `start`, `candidates` (open tasks for a free slot), `reload` (also moves to a new day) |
| `today_state.dart` | 27 | Sealed state family: `TodayLoading`, `TodayLoaded` (day and `TodayPlan`), `TodayError` |

## Conventions in this slice

- **Not the task list.** A search or filter in Tarefas must never hide a task
  from Hoje, so this cubit makes its own queries.
- **Closed date ranges only.** An open range also returns undated tasks, which
  could push today's past the 500-row query limit.
- **The last read wins.** An older, slower read never replaces a newer one.

## Upstream dependencies

`domain/tasks/` (`Item`, `ItemRepository`, `SizeCategory`, `TodayPlan`) ·
`core/failures/`.
