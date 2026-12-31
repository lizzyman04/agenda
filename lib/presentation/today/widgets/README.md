# presentation/today/widgets

## Responsibility

The pieces of Hoje. Plain data and callbacks in, widgets out; only `near_goals.dart` and the quote gate, in `quote/`, read cubits.

## Files

| File | Lines | Role |
|------|------:|------|
| `today_header.dart` | 56 | Date, how much of the day is left, and the Settings gear |
| `due_card.dart` | 95 | Asks whether a bill or income due was settled: yes, another amount, not yet |
| `near_goals.dart` | 58 | The goals with at most 30 days to go, two at most |
| `goal_card.dart` | 84 | A close goal on the strip: days to go, a bar and what is left |
| `money_strip.dart` | 104 | Balance, the oldest payment due and the close goals; `MoneyStrip.dueBy` picks the payments |
| `strip_figure.dart` | 56 | A label and an amount on the strip |
| `today_board.dart` | 136 | The 1-3-5 layout, with free slots and "Mais para hoje" |
| `task_block.dart` | 137 | A big or medium task as a block of colour |
| `small_task_tile.dart` | 86 | A small task |
| `empty_slot.dart` | 49 | A free slot that adds a task of that size |

## Conventions in this slice

- **Size is the message.** Big, medium and small differ in size, not in labels.
- **Large text means one column.** Above 140% the grids stop being grids.
- **A finished recurring task cannot be reopened here**: its next date exists.

## Upstream dependencies

`domain/tasks/` · `domain/finance/recurring/` · `config/theme/` ·
`presentation/settings/widgets/` · `presentation/tasks/widgets/task_check.dart` · `generated/l10n/`.
