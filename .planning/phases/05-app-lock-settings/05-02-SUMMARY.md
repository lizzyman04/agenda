---
phase: 05-app-lock-settings
plan: 02
status: complete
requirements: [DATA-05, DATA-06]
---

# 05-02: Every Lock Starts Fresh

| Guarantee | Where |
|-----------|-------|
| Each return past the timeout builds a new lock layer, so an open reset screen is dropped | `AppLockState.epoch`, `lock_layer.dart` |
| The keypad works again when the app relocks during the unlock fade | `lock_screen_cubit.dart` |
| A PIN flag that cannot be read locks the app and turns the window shield on | `pin_configured_flag.dart`, `app_lock_startup.dart` |

**Tests:** `lock_gate_relock_test.dart` and new cases in the lock and startup tests. Before the change, "past the timeout: the reset screen is gone" and "a late success opens nothing" found a `PinSetupScreen` where none was expected, and the relock during the fade left the keypad dead.
