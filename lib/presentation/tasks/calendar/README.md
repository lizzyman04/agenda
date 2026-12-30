# presentation/tasks/calendar

The Calendário view of the Tarefas tab (UX-11): the same tasks by hour, by part
of the day, by day of the month and by month.

## Files

| File | Lines | Role |
|------|------:|------|
| `calendar_screen.dart` | 110 | `CalendarScreen` — the view itself: switcher, header and the chosen span |
| `calendar_header.dart` | 78 | `CalendarHeader` — the title, back, forward and "Hoje" |
| `calendar_day.dart` | 146 | `CalendarDay` — the hours of a day, with tasks without a time first |
| `calendar_week.dart` | 149 | `CalendarWeek` — morning, afternoon and evening of seven days |
| `week_cell.dart` | 87 | `WeekCell` — one part of one day |
| `calendar_month.dart` | 129 | `CalendarMonth` — the days with a dot per task |
| `calendar_year.dart` | 95 | `CalendarYear` — a card per month |
| `calendar_tile.dart` | 68 | `CalendarTile` and `calendarTone` — one task and its colours |
| `show_now.dart` | 27 | `ShowNow` — scrolls to the current hour or month when it appears |

## Conventions in this slice

- **Empty space adds, a task opens.** An empty hour or part of the day opens the
  form with date and time filled in; a day with tasks opens that day.
- **Everything scrolls together**, so large text on a small screen still fits.
- **Only the next occurrence of a recurring task is stored.** Later ones are
  worked out in `domain/tasks/calendar/` and opened as the task itself.
