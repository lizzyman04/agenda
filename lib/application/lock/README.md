# application/lock

App-lock state, the lock-screen keypad logic, **PIN verification** and
**biometric unlock** (DATA-05, DATA-06, D-05, D-07, D-08).

## Responsibility

Answer each PIN attempt from persisted state: check the D-07 attempt ladder,
compare the PIN against the stored PBKDF2 record and record the outcome in
secure storage. Hashing lives in `infrastructure/lock/pbkdf2_pin_hasher.dart`,
storage in `infrastructure/lock/secure_pin_store.dart`, and the ladder itself
in `domain/lock/lock_attempts.dart`. Also own whether the app is locked
(`AppLockCubit`, seeded synchronously for frame 1) and the keypad entry
state of the lock screen (`LockScreenCubit`). Creating, changing, disabling
and resetting the PIN lives in the `setup/` nest. Nothing here renders UI;
the lock layer lives in `presentation/lock/`.

## Files

| File | Lines | Role |
|------|------:|------|
| `app_lock_state.dart` | 43 | `AppLockState(pinEnabled, locked, obscured, epoch)` with `copyWith`; `epoch` counts lock episodes and only grows |
| `app_lock_cubit.dart` | 113 | `AppLockCubit(prefs, ExcursionGuard, {@ignoreParam clock})` (`@lazySingleton`, one app-wide instance) — seeds `pinEnabled`/`locked` synchronously in the constructor from `readPinConfigured`; `unlock()`; `pinEnabledChanged(enabled:)` always leaves it unlocked; lifecycle: `onInactive()` sets `obscured` when a PIN is on, `onHidden()` records the first hidden time of a trip and whether `ExcursionGuard.isActive` then (D-03), `onResumed()` reads `StorageKeys.lockTimeoutSeconds` (default 60), asks `shouldLockOnResume` and emits ONE state (`obscured: false`, `locked` if due, and `epoch + 1` on every return past the timeout, also when already locked) |
| `pin_configured_flag.dart` | 16 | `readPinConfigured(prefs)` — the one reading of `StorageKeys.pinConfigured`, shared with `startAppLock`: absent is false, an unreadable value is true (fail closed) |
| `lock_screen_state.dart` | 133 | `LockEntryPhase` (`loading`, `ready`, `verifying`, `coolingDown`); the status-line model `LockMessage` (`WrongPinMessage(remaining)`, `CooldownMessage(remaining)`, `CheckFailedMessage`, and `MismatchMessage` for PIN setup) and `rejectionMessage(PinVerifyOutcome)`; `LockScreenState(phase, digitCount, message, errorTick, biometricOffered)` and `LockScreenState.entry(...)` (no digits) — the digit COUNT only, never the digits; `errorTick` increments on every rejected entry (the dots shake on change) |
| `lock_screen_cubit.dart` | 150 | `LockScreenCubit(PinVerifier, AppLockCubit, LockDeviceAuth, {clock})` (`@injectable`, one per lock screen) — keeps the digits in a private field; `start()` loads attempts and `biometricOffered`: a running cooldown enters `coolingDown` at once, an `Err` or throw shows `CheckFailedMessage` in `ready`; `addDigit` clears any message and auto-submits the 4th digit once to `PinVerifier.verify(digits, clock())`; only `PinVerified` or a biometric success calls `AppLockCubit.unlock()`, and a verified PIN returns the state to `ready` with no digits. `PinRejected(n)` → `WrongPinMessage(n)`, `PinCheckFailed` or an exception → `CheckFailedMessage`, `PinCoolingDown` → `coolingDown` with a `CooldownTicker` that ends in `ready`; each bumps `errorTick`. Digit input acts only in `ready`. `requestBiometric(prompt)` (any phase but `verifying`, including `coolingDown`): success → `resetAttempts()` then `unlock()`, `unavailable` → `biometricOffered: false`, anything else → no change. `autoPromptBiometric(prompt)` runs it at most once per cubit. `confirmForgotPin(prompt)` (D-06) delegates to `LockDeviceAuth.confirmForgotPin` in every phase, a cooldown included, and changes no state |
| `cooldown_ticker.dart` | 47 | `CooldownTicker({clock})` — shared by `LockScreenCubit` and `setup/PinSetupCubit`: `start(attempts, onTick:, onDone:)` recomputes the cooldown left from the persisted `LockAttempts` every second (`Timer.periodic`), calls `onTick` while it is above zero, then `onDone` once and stops; `cancel()` is idempotent |
| `lock_device_auth.dart` | 75 | `LockDeviceAuth(DeviceAuthGateway, prefs)` (`@injectable`) — `biometricOffered()` = (`StorageKeys.biometricUnlockEnabled` ?? true, a throw counting as absent) && `biometricAvailability() == enrolled`; `unlockWithBiometrics(prompt)` = `authenticate(prompt, biometricOnly: true)`; `hasDeviceCredential()` (a throw is false); `confirmDeviceCredential(prompt)` = `authenticate(prompt, biometricOnly: false)`; `confirmForgotPin(prompt)` = `noDeviceCredential` without a screen lock (no prompt), else `confirmDeviceCredential` while biometric unlock is on and the gateway's `confirmCredentialOnly` while it is off. Nothing throws (an error is `cancelled`) and nothing unlocks |
| `setup/` | — | Nest: `PinLifecycle` (enable / change / disable / reset with the safe write order), `PinSetupCubit` / `PinSetupState`; see `setup/README.md` |
| `pin_verifier.dart` | 102 | `PinVerifyOutcome` (`PinVerified`, `PinRejected(remaining)`, `PinCoolingDown(attempts)`, `PinCheckFailed`) and `PinVerifier` — `verify(pin, now)` checks format, cooldown, record and hash, and persists the new attempt state before answering; `loadAttempts`; `resetAttempts` |

## Conventions in this slice

- **Persist attempts before revealing a result.** A wrong PIN's new attempt
  state is awaited into secure storage before `PinRejected` or
  `PinCoolingDown` is returned, so killing the app mid-verify cannot erase a
  counted failure. During a cooldown nothing is hashed or counted.
- **Fail closed.** A malformed PIN, a missing or malformed record, or any
  storage `Err` yields `PinCheckFailed`, never `PinVerified`. Recovery is the
  forgot-PIN flow, not an open lock.
- **A proof ends with its episode.** A return past the timeout always
  starts a new `epoch`, so nothing proven on the lock layer before it counts.
- **Lock only after `hidden`.** `inactive` alone (notification shade,
  biometric sheet) never locks; background time uses the injected wall
  clock and a clock moved back locks.
- **A cooldown is read, never remembered.** The countdown is recomputed
  from the persisted `LockAttempts.cooldownRemaining(clock())` on every
  tick, and `start()` resumes a running cooldown before accepting input, so
  killing the app cannot reset or shorten the wait (T-05-26).
- **Biometrics are an alternative path; the keypad is always available.**
  Only `DeviceAuthResult.success` unlocks; cancel, failure, lockout and
  every error keep the lock with no extra message. A biometric success
  resets the D-07 counter like a correct PIN.
- **Never log PIN material.** No PIN, record, salt or hash appears in a log,
  exception or failure message; failures carry the exception type only.

## Upstream dependencies

`domain/lock/` (`LockAttempts`, `PinHasher`, `isValidPin`, `PinStore`,
`DeviceAuthGateway`) · `core/utils/guarded.dart` ·
`core/failures/` (`Result`) · `domain/lock/lock_policy.dart` (`shouldLockOnResume`) · `domain/lock/excursion_guard.dart`.
