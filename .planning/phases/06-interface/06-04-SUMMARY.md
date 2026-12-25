---
phase: 06-interface
plan: 04
status: complete
requirements: [UX-09]
---

# 06-04: Matriz

| Part | Where |
|------|-------|
| Setting a task's quadrant | `Item.inQuadrant` |
| Board, open quadrant, drag and "Mover" | `lib/presentation/tasks/widgets/matrix/` |
| Saving and undo | `eisenhower_screen.dart` |

**Decisions**
- Undo moves the task as it is now: an edit made meanwhile is kept, and a completed or deleted task stays so.
- With large text the quadrants stack and each says what it means, because the axes no longer line up.

**Differs from the sketch:** finished tasks leave the matrix instead of being counted, because the task list this view shares does not load them.

**Tests:** full suite, 1379 passed, also with the app id `com.lizzyman04.agenda`. The release build starts on an Android 13 phone.
