# presentation/lock/keypad

The shared PIN keypad, used by the lock screen and the PIN setup screen.

## Responsibility

Draw the 3x4 keypad and the four PIN dots per UI-SPEC "PinKeypad", and
report taps. The keypad holds no digits: callers pass the count.

## Files

| File | Lines | Role |
|------|------:|------|
| `pin_keypad.dart` | 64 | `PinKeypad(digitCount, onDigit, onBackspace, onClear, enabled, leading)` — 1-2-3 / 4-5-6 / 7-8-9 / `leading`-0-backspace, three equal columns, gaps of 10. A long press on backspace clears. `enabled: false` never disables `leading` |
| `keypad_key.dart` | 122 | `keypadKeyHeight` (66); `DigitKey` — rounded key with a large digit and a haptic; `KeypadIconKey` — icon key named by its tooltip, dimmed when `onTap` is null |
| `pin_dots.dart` | 133 | `PinDots(count, errorTick)` — four 38 dp marks: a ring when empty, a sun block when filled; one semantics node. A new `errorTick` turns them coral and shakes them for 300 ms; with animations off they only change colour |
| `biometric_key.dart` | 29 | `BiometricKey(onPressed)` — the bottom-left key: a `KeypadIconKey` with `Icons.fingerprint` (Android) or `Icons.face` (iOS, from `Theme.platform`), size 32, `cs.onSurface`, tooltip `lockBiometricToggle`. The lock screen passes it as `PinKeypad.leading` only when biometrics are offered, so `enabled: false` (cooldown) never disables it |
| `lock_status_line.dart` | 63 | `LockStatusLine(message)` — fixed 40 dp, `bodyMedium`, max 2 lines, `Semantics(liveRegion: true)`: `WrongPinMessage` → `lockWrongPin` and `CheckFailedMessage` → `lockErrorGeneric` in `cs.error`, `CooldownMessage` → `lockCooldown(m:ss)` in `cs.onSurfaceVariant`; `formatCooldown(Duration)` (`m:ss`, seconds rounded up) |

## Conventions in this slice

- **Every icon-only key has a tooltip**, and the tooltip is its accessible
  name. Tooltips need an Overlay: on the lock screen it comes from the lock
  layer's own Navigator.
- **Count only.** The entered digits are never passed to these widgets.
- **Errors in words.** On the blue both the error and the wait are white;
  the coral marks and the shake tell a wrong entry apart.
- **Biometrics are an alternative path; the keypad is always available.**
  The biometric key only adds a way in; it never hides or disables a digit
  key, and without biometrics its slot is empty so 0 stays
  centred.
- **Reduced motion keeps the meaning.** Without the shake, the error dots
  still show for the same 300 ms.

## Upstream dependencies

`generated/l10n/` (`lockDeleteDigit`, `lockBiometricToggle`, `lockDigitsEntered`, `lockWrongPin`,
`lockCooldown`, `lockErrorGeneric`) · `application/lock/lock_screen_state.dart`
(`LockMessage`).
