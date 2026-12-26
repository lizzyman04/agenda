---
status: testing
phase: 05-app-lock-settings
source: [05-01-SUMMARY.md, 05-02-SUMMARY.md, 05-03-SUMMARY.md, 05-04-SUMMARY.md]
---

## Current Test

number: 1
name: iOS: build Runner on a Mac
expected: Runner compiles, including the scene and app delegates
awaiting: user response

## Tests

### 1. iOS: build Runner on a Mac
expected: Runner compiles, including the scene and app delegates
result: [pending]

### 2. iOS: unlock with Face ID
expected: The system asks for Face ID permission once, and a match unlocks the app
result: [pending]

### 3. iOS: open the App Switcher with a PIN set
expected: The app card shows the privacy cover, never content
result: [pending]

### 4. Android and iOS: forgot PIN
expected: Coming back after the timeout asks for the device check again; with biometric unlock off, only the device PIN, pattern or password is accepted
result: [pending] — seen on 2026-12-26 (Android): with biometric unlock off, only the device password is offered. Left: finish the reset, the timeout, iOS

### 5. Android 7 to 10: forgot PIN with biometric unlock off
expected: With a fingerprint enrolled, a dialog explains why the reset is refused; without one, the system asks for the device credential
result: [pending]

### 6. Android: lock right after deleting a task
expected: No Undo bar shows on the lock screen, with TalkBack off and on
result: [pending] — seen on 2026-12-26: no Undo on the lock screen with TalkBack off. Left: TalkBack on

### 7. iOS: forgot PIN with biometric unlock off
expected: The passcode sheet opens at once and never scans a face or finger; cancel returns to the keypad
result: [pending]

## Summary

total: 7
passed: 0
issues: 0
pending: 7
skipped: 0
blocked: 0

## Gaps
