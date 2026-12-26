---
phase: 06-interface
plan: 08
status: complete
requirements: [UX-01, UX-05, UX-06, UX-07]
---

# 06-08: Whole-app check

| Part | Where |
|------|-------|
| Shared check | `test/support/screen_check.dart` |
| Settings, lock, welcome, backup, dialogs and sheets | `test/presentation/whole_app_test.dart` |
| Hoje, tasks and finance | their own tests, with the same check |

**Fixed on the way**
- In dark mode, the red buttons for deleting a goal, deleting safety copies and importing had white text on light pink.
- With large text, the buttons of the import page ran off the screen.
- The task search field was too small a target for a screen reader. Tasks and currencies now share one field.
- The GTD guide moved between questions even with animations off.
