# Phase 5: App Lock and Settings

An optional PIN with biometric unlock, one Settings screen and a one-time privacy statement.

<decisions>

## Decisions

### Lock timing
- **D-01:** Lock applies on **cold start AND on resume from background** after a timeout. Timeout persisted in `StorageKeys.lockTimeoutSeconds`.
- **D-02:** Default timeout **1 minute**, user-configurable in Settings: immediate, 30 s, 1 min, 5 min, 15 min.
- **D-03:** App-initiated excursions (file_picker for backup export/import, OS permission dialogs, local_auth prompt itself) **do not trigger a lock** on return. `ExcursionGuard` wraps those calls.
- **D-04:** When PIN is enabled, app content is **hidden in the app switcher**: privacy overlay on `AppLifecycleState.inactive`/`hidden`; on Android also `FLAG_SECURE` (blocks screenshots). When PIN is disabled, no overlay and no FLAG_SECURE.

### PIN and biometrics
- **D-05:** PIN is **4 digits**. Stored only as a salted hash in `flutter_secure_storage` — never plain, never in SharedPreferences (`StorageKeys.pinConfigured` is a non-secret flag only).
- **D-06:** "Forgot PIN" asks for a device check. While biometric unlock is on, a biometric or the device credential passes. With biometric unlock off, only the device PIN, pattern or password does. On success the user sets a new PIN and keeps all data.
- **D-07:** Failed attempts: after **5 wrong PINs**, escalating cooldown **30 s → 1 min → 5 min → 15 min** (capped). Attempt count and cooldown end persist across app kills (secure storage), so killing the app does not reset them.
- **D-08:** Biometric prompt **auto-opens** when the lock screen appears; cancel falls back to PIN keypad. A **biometrics toggle** in Settings, default ON when the device supports enrolled biometrics, hidden/disabled otherwise.

### Settings screen
- **D-09:** Entry point is a **gear icon in the AppBar**. Not a shell tab.
- **D-10:** Single scrollable list with sections, in order: **General** (language), **Security** (PIN on/off/change, biometrics toggle, lock timeout), **Notifications** (row opening `NotificationSettingsScreen`), **Data** (row opening `BackupScreen`), **About** (privacy statement re-read, app version).
- **D-11:** Language picker has **two options only**: Português (Brasil) / English, applied instantly via existing `LocaleCubit.setLocale`. No "follow system" option.

### First-launch privacy statement
- **D-12:** **One screen**, shown once before main UI (gated by `StorageKeys.privacyStatementShown`): headline "Seus dados nunca saem deste aparelho" / "Your data never leaves this device", a language switch at the top, short bullets, and a "Começar"/"Get started" button that sets the flag.
- **D-13:** Bullets: (1) works offline, no account; (2) no analytics or crash reporting; (3) no cloud backup — export a JSON backup to keep your data safe (phase 4, D-13); (4) optional PIN available in Settings.
- **D-14:** Same screen reachable read-only from **Settings > About**.

</decisions>
