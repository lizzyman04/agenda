# application/notifications

Raises the **alerts that depend on an in-app event**, which a pre-scheduled
one-shot cannot represent (D-05, D-06), and holds the cubit behind the
notification settings page (NOTF-08, NOTF-09, NOTF-10).

## Responsibility

Watch the finance data and raise the alerts a pre-scheduled one-shot cannot
represent: budget threshold crossings (on transaction and budget changes) and
an off-track goal (when the app opens). Both hand each new alert to the
immediate-alert dispatcher. Nothing here schedules the time-based reminders:
the planners in `domain/notifications/planner/` and the reconcile runner own
those.

## Files

| File | Lines | Role |
|------|------:|------|
| `budget_alert_evaluator.dart` | 149 | `BudgetAlertEvaluator` — `start` prunes stale markers, seeds the month silently and subscribes; `evaluate` dispatches one alert per category per threshold per month; `reseedAfterImport` rebuilds the markers after a restore |
| `budget_month.dart` | 80 | `loadBudgetMonth` (one month of spend, limits and names; null if any read fails), `crossedThresholds` and `crossedBudgetKeys` |
| `debounced_single_flight.dart` | 51 | `DebouncedSingleFlight` — 300 ms debounce, at most one run in flight and one queued |
| `notification_settings_cubit.dart` | 150 | `NotificationSettingsCubit` — loads prefs, permission and exact-alarm capability, follows the waiting count and `prefs.watch()`, and persists every setter (`setEnabled`, quiet hours, briefing and quote controls) before emitting. `requestPermission` asks the OS once; after a refusal (`permissionRequested`) it opens the system settings instead. Never schedules: the coordinator reacts to the prefs stream |
| `notification_settings_state.dart` | 83 | `NotificationSettingsInitial` and `NotificationSettingsLoaded` (prefs, permission, exact capability, waiting count, `permissionRequested`: an OS request ended without the permission) |
| `goal_alert_evaluator.dart` | 130 | `GoalAlertEvaluator` — `evaluateOnOpen` raises at most one off-track alert per goal per week; `reseedAfterImport` marks current off-track goals silently |
| `auto_start_cubit.dart` | 34 | `AutoStartCubit` — a `Cubit<bool>`, true on makers that block closed apps; `isDue` and `markTold` keep the notice to one time |
| `reminder_access_cubit.dart` | 79 | `ReminderAccessCubit` — what keeps reminders from arriving (`ReminderAccess`), for the card on Hoje; "not now" hides it for seven days |

## Conventions in this slice

- **Evaluators mark state before dispatching, roll the marker back when the
  dispatch reports it raised nothing, and never write a marker while the kind
  is disabled.** A crash after the marker cannot repeat the alert, a refused
  or not-yet-asked permission never consumes the week, and switching the kind
  back on still yields the alert. The on-open path never raises the
  permission prompt (`promptIfNeeded: false`).
- **Alerts follow changes.** There is no scheduled job; the evaluator
  subscribes to `watchChanges()` and does not evaluate at start.
- **Silent seeding.** The first start of a month, and a restore, mark the
  thresholds already crossed without alerting, so existing overspend never
  produces an alert storm. Seeding is skipped while the kind is off.
- **Highest threshold only.** A jump from below 80% to over 100% raises the
  100% alert and marks the 80% one, so no stale 80% alert follows.
- **Alert text is a name and a percentage, never an amount.**
- **Markers are pruned on start** (`isStaleAlertKey`): budget keys older than
  two months, seeded keys of past months, goal markers older than eight weeks.
- **Nothing throws.** A repository `Err` ends the pass quietly.
- **The settings cubit persists, then emits, and stops there.** Minutes are
  clamped to 0..1439; enabling a kind while the OS permission is missing
  raises the system prompt in context first; setters are no-ops until
  `start()` has produced `Loaded`. A refused request flips the denied banner
  to "Open settings" (`permissionRequested`); the next tap opens the system
  settings and the resume refresh clears the flag once the permission is
  granted.

## Upstream dependencies

`domain/` (repository interfaces, `AlertStateStore`, budget threshold and goal
off-track rules, `PlannedNotification`) · `application/finance/budget/budget_aggregator.dart`
(`mergeBudgetData`) · `core/` · `shared_preferences` (stored locale only).
Exception to the layer rule: the evaluators call
`infrastructure/notifications/sync/immediate_alert_dispatcher.dart`, because
the dispatcher is the one place that applies the kind toggle, the permission
gate and quiet hours.
