---
phase: 05-app-lock-settings
plan: 03
status: complete
requirements: [DATA-06]
---

# 05-03: Forgot PIN Follows the Biometric Choice

With biometric unlock off, "Esqueci meu PIN" accepts only the device PIN, pattern or password. With it on, nothing changes.

| Platform | Behaviour with biometric unlock off |
|----------|-------------------------------------|
| Android 11 and later | System sheet for the device credential alone; the app also checks what was used |
| Android 7 to 10, no biometric enrolled | System confirm screen |
| Android 7 to 10, biometric enrolled | Refused, with a dialog that says why and what to do |
| iOS | Passcode sheet through an access control |

**Where:** `LockDeviceAuth.confirmForgotPin`, `device_credential_channel.dart`, `DeviceCredentialPrompt.kt`, `AppDelegate.swift`. No package was added.

**Tests:** the preference-off case failed first with "No matching calls", because the usual prompt was used. The native code is pinned by `lock_platform_contract_test.dart`, which reads the source and does not run it.

**Not verified:** the Swift code has never been compiled, and no native path has run on a device. See checks 1, 4, 5 and 7 in `05-UAT.md`.
