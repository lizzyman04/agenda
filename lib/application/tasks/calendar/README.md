# application/tasks/calendar

The tasks of one day, week, month or year, for the Calendário view.

## Files

| File | Lines | Role |
|------|------:|------|
| `calendar_cubit.dart` | 100 | `CalendarCubit` — reads the range in view, follows changes, and moves between views and dates |
| `calendar_state.dart` | 44 | `CalendarState` — the view, the day in focus and the tasks by day |

The date arithmetic and the days a recurring task comes back are pure functions
in `domain/tasks/calendar/`.
