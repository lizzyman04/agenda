# presentation/today/widgets

## Responsibility

The pieces of Hoje. Plain data and callbacks in, widgets out; no cubits.

## Files

| File | Lines | Role |
|------|------:|------|
| `today_header.dart` | 54 | Date, how much of the day is left, and the Settings gear |
| `money_strip.dart` | 147 | Balance and the oldest payment due; `MoneyStrip.dueBy` picks the payments |
| `today_board.dart` | 132 | The 1-3-5 layout, with free slots and "Mais para hoje" |
| `task_block.dart` | 124 | A big or medium task as a block of colour |
| `small_task_tile.dart` | 66 | A small task |
| `empty_slot.dart` | 49 | A free slot that adds a task of that size |
| `task_check.dart` | 73 | The check, and `shapeDuration` (zero with reduced motion) |

## Conventions in this slice

- **Size is the message.** Big, medium and small differ in size, not in labels.
- **Large text means one column.** Above 140% the grids stop being grids.
- **A finished recurring task cannot be reopened here**: its next date exists.

## Upstream dependencies

`domain/tasks/` · `domain/finance/recurring/` · `config/theme/` ·
`presentation/settings/widgets/` · `generated/l10n/`.
