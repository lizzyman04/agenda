---
phase: 06-interface
plan: 07
status: complete
requirements: [UX-09]
---

# 06-07: Settings, lock, welcome, notifications and backup

| Part | Where |
|------|-------|
| Cards and rows | `lib/presentation/shared/widgets/card_section.dart` |
| Lock and PIN | `lock/widgets/lock_theme.dart`, `lock_page_layout.dart`, `lock/keypad/` |
| Welcome | `onboarding/widgets/method_shape.dart` |
| Backup | `backup/widgets/full_backup_block.dart` |

**Decisions**
- The lock pages look the same in light and dark mode.
- A wrong PIN is said in white words, with coral marks: red cannot be read on the blue.
- The cover shown in the app switcher uses the same blue.

**Differs from the sketch:** Settings also has currency and the quote of the day, and the full backup button says it is a JSON file.
