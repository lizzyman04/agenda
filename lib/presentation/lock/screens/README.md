# presentation/lock/screens

The PIN lock screen, the PIN setup screen and the forgot-PIN flow.

## Responsibility

Render the lock screen and forward keypad input to its own
`LockScreenCubit`. Open the D-08 biometric auto-prompt once per lock
episode. Run "Esqueci meu PIN" (D-06) through the device credential. Render
the PIN setup screen for creating, changing, turning off and resetting the
PIN over its own `PinSetupCubit`.

## Files

| File | Lines | Role |
|------|------:|------|
| `lock_screen.dart` | 136 | `LockScreen` — owns `getIt<LockScreenCubit>()`. Opens the biometric prompt once, after the first frame and only while the app is resumed. `lockTheme` and `LockPageLayout`: app name, title, `PinDots`, `LockStatusLine`; then `PinKeypad` (digits disabled while loading, checking and waiting; the biometric key never is) and `ForgotPinButton` |
| `forgot_pin_button.dart` | 99 | `lockAuthPrompt(l10n, reason)` — the shared OS prompt text (`lockBiometricSheetTitle`, `lockBiometricSheetHint`, `lockUsePin`). `ForgotPinButton(onConfirm, resetPage)` — `TextButton(lockForgotPin)`, never disabled; on tap calls `onConfirm(lockAuthPrompt(l10n, lockForgotReason))` once at a time: `success` pushes `resetPage` on the enclosing (lock layer's) Navigator, `noDeviceCredential` shows `showForgotPinUnavailableDialog`, anything else (or a throw) does nothing. Never unlocks |
| `forgot_pin_dialog.dart` | 29 | `showForgotPinUnavailableDialog(context, body:)` — scrollable `AlertDialog` with `lockForgotUnavailableTitle`, the reason and one `TextButton(lockGotIt)`: no screen lock, or an Android version that cannot ask for the device credential alone. The app stays locked (D-06) |
| `pin_setup_app_bar.dart` | 47 | `PinSetupAppBar(mode, cubit, onCancel)` — title by mode and the close `IconButton`, disabled while `PinSetupState.canCancel` is false; not used in reset mode |
| `pin_setup_screen.dart` | 150 | `PinSetupScreen(mode)` — owns `getIt<PinSetupCubit>()`. The same page without the biometric key or the forgot button. Pops `true` on success, `false` when closed or backed out. Reset mode has no AppBar and cannot be left; when done it unlocks and confirms over the app |

## Conventions in this slice

- **The screen owns its cubit**, created per lock episode, so digits from a
  previous episode can never survive.
- **Biometrics are an alternative path; the keypad is always available.**
  A cancelled, failed or locked-out prompt shows no message: the OS sheet
  already explained, and the keypad simply stays.
- **Forgot PIN never opens the lock.** Only `DeviceAuthResult.success`
  leads to reset mode, and only saving the new PIN unlocks. With
  biometric unlock off, only the device PIN, pattern or password counts.
  When the device cannot do that check, the app stays locked and says why.
- **Cancelling PIN setup changes nothing.** Close and back share one
  exit that pops `false`, blocked while a check or save runs.

## Upstream dependencies

`application/lock/` (`LockScreenCubit`, `LockScreenState`, `AppLockCubit`,
`setup/PinSetupCubit`, `setup/PinSetupState`) ·
`domain/lock/device_auth_gateway.dart` (`DeviceAuthPrompt`) · `../keypad/` ·
`config/di/injection.dart` (`getIt`) · `generated/l10n/`.
