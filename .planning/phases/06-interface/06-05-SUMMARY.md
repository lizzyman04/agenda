---
phase: 06-interface
plan: 05
status: complete
requirements: [UX-09]
---

# 06-05: Task screens

| Part | Where |
|------|-------|
| List, 1-3-5 and GTD | `lib/presentation/tasks/screens/`, `task_actions.dart` |
| Task and project pages | `widgets/detail/`, `project_screen.dart`, `task_delete.dart` |
| Form | `form/widgets/` |
| GTD guide | `form/gtd/` |

**Decisions**
- A 1-3-5 choice is the task's size and today's date, so it survives closing the app.
- The GTD guide ends in "Save task" and saves.
- A monthly task follows the day of its new date.

**Fixed on the way**
- "It's an idea" and "Someday" said they were saved and saved nothing; they now end in the review.
- Removing a finance link while editing kept it.
- "This month" in the guide gave a date in the next month.
- The form had no field for the GTD context.

**Differs from the sketch:** subtasks live on the project page, because only projects have them.
