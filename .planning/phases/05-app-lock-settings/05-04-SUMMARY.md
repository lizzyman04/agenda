---
phase: 05-app-lock-settings
plan: 04
status: complete
requirements: [DATA-05]
---

# 05-04: Nothing Leaks Onto the Lock, and Cancel Means Cancel

| Guarantee | Where |
|-----------|-------|
| App SnackBars and their Undo never show on the lock screen, and are gone after unlocking | `lock_layer.dart` (own messenger), `lock_gate.dart` |
| PIN setup cannot be left while a check or save runs, so "cancelled" always means nothing changed | `PinSetupState.canCancel`, `pin_setup_app_bar.dart` |
| "PIN alterado" shows over the app, not on the fading lock | `app_messenger.dart` |

**Tests:** `lock_gate_snackbar_test.dart` (screen reader off and on) and the group "leaving while work is in flight" in `pin_setup_screen_test.dart`. Before the change, UNDO was found on the lock screen in both screen reader cases, and closing during a check or save returned `[false]`.
