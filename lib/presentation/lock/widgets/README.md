# presentation/lock/widgets

The lock layer mounted in `MaterialApp.builder`.

## Responsibility

Stack the lock screen above the app Navigator while locked, hide the app
from paint, hit-testing and screen readers, and fade the lock out on unlock.
Forward app-lifecycle changes to `AppLockCubit` and paint the privacy
overlay above everything while the app is not in the foreground.

## Files

| File | Lines | Role |
|------|------:|------|
| `app_messenger.dart` | 12 | `appMessengerOf(context)` — the app's messenger seen from the lock layer, for a confirmation that must show over the unlocked app |
| `lock_gate.dart` | 68 | `LockGate` (stateful) — owns an `AppLifecycleListener` forwarding `onInactive` / `onHide` / `onResume` to `AppLockCubit`; `BlocConsumer<AppLockCubit>` clears the app SnackBars when a lock episode starts and builds → `Stack(fit: expand)` of, bottom to top, `Offstage(TickerMode(child))`, `LockLayer` and `PrivacyOverlay` (while `obscured`) |
| `lock_layer.dart` | 101 | `LockLayer(locked, epoch)` — its own `ScaffoldMessenger` and `Navigator` (in `HeroControllerScope.none`) keyed by `epoch`, starting at `LockScreen`; it appears instantly on lock (and unfocuses the primary focus, closing a soft keyboard opened behind it) and fades out over 150 ms on unlock (`lockFadeKey`), instantly when `MediaQuery.disableAnimationsOf` is true. While fading it ignores pointers and is excluded from semantics |
| `privacy_overlay.dart` | 39 | `PrivacyOverlay` — `lockTheme`, full-bleed `ColoredBox(cs.surface)` with `Icons.lock_outline` (64, `onSurfaceVariant`), gap 16 and `l10n.appName` in `titleMedium`; no motion (D-04) |
| `lock_theme.dart` | 37 | `lockTheme(base)` — white on the brand blue for the lock, PIN and cover pages, the same in light and dark mode. Errors are said in words, in white |
| `lock_page_layout.dart` | 50 | `LockPageLayout(top, bottom)` — the question at the top, the keypad at the bottom; scrolls when both do not fit |

## Conventions in this slice

- **One lock layer per lock episode.** A new `epoch` disposes every route on
  the layer (the reset screen included) and builds a new `LockScreen`.
- **Same-frame reveal.** The app is onstage in the frame the cubit emits
  unlocked; only the lock layer animates.
- **Overlay on `inactive`.** Frames stop at `hidden`, so the overlay must
  be painted on `inactive`. On resume the overlay is
  replaced by the lock screen in one state change: no content frame.
- **Back is not intercepted**: the lock layer is not a
  route, so the app Navigator's pop never removes it.

## Upstream dependencies

`application/lock/` (`AppLockCubit`, `AppLockState`) · `../screens/`.
