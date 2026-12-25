---
phase: 06-interface
plan: 01
status: complete
requirements: [UX-07]
---

# 06-01: Theme, Fonts and Appearance

| Part | Where |
|------|-------|
| Colours, type, shapes, light and dark | `lib/config/theme/` |
| Fonts and their licenses | `assets/fonts/` |
| System, light or dark | `AppearanceCubit`, Settings > General |

**Tests:** `agenda_theme_test.dart` compares every colour with `agenda.css` and checks contrast; `appearance_cubit_test.dart` and the settings tests cover the choice. Full suite: 1321 passed.
