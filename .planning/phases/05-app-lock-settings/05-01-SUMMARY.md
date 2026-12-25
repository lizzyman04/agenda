---
phase: 05-app-lock-settings
plan: 01
status: complete
requirements: [DATA-05, DATA-06, UX-01, UX-03]
---

# 5. App Lock and Settings: Summary

| Part | Where |
|------|-------|
| Rules | `lib/domain/lock/` |
| Storage and device checks | `lib/infrastructure/lock/` |
| State | `lib/application/lock/`, `lib/application/settings/` |
| Screens | `lib/presentation/lock/`, `lib/presentation/settings/`, `lib/presentation/onboarding/` |
| Native code | `MainActivity.kt`, `AppDelegate.swift`, `SceneDelegate.swift` |

**Tests:** `test/domain/lock`, `test/infrastructure/lock`, `test/application/lock`, `test/presentation/lock`, `test/presentation/settings`, `test/presentation/onboarding`. Checks that need a phone are in `05-UAT.md`. Plans 05-02 to 05-04 complete the lock guarantees.
