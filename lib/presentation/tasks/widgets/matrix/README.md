# presentation/tasks/widgets/matrix

The Eisenhower matrix (UX-09).

## Responsibility

Draw the board and one open quadrant, and offer both ways to move a task.
Saving and undo belong to `EisenhowerScreen`.

## Files

| File | Lines | Role |
|------|------:|------|
| `matrix_board.dart` | 141 | The board with both axes, or one quadrant open with the others below |
| `quadrant_tile.dart` | 107 | A quadrant on the board: name, count, first three tasks |
| `quadrant_full.dart` | 141 | A quadrant at full width, and the small tiles of the others |
| `quadrant_drop_area.dart` | 56 | The coloured shape that takes a dragged task |
| `matrix_task_row.dart` | 115 | A task: check, title, hold to drag, and "Mover" at full width |
| `move_task_sheet.dart` | 70 | Asks for the quadrant; the way to move without dragging |
| `quadrant_look.dart` | 51 | Words and colours of a quadrant |

## Conventions in this slice

- **Dragging is never the only way.** Whatever moves by drag also moves by
  "Mover".
- **Large text stacks the quadrants**, and each says what it means, because
  the axes no longer line up.

## Upstream dependencies

`domain/tasks/` · `config/theme/` · `../task_check.dart` · `generated/l10n/`.
