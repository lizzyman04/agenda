# Phase 4: Notifications and Backup

Every reminder and alert, planned on the device and safe across reboots, plus export and atomic import of all data.

<decisions>

## Decisions

### Reminder timing
- **D-01:** Task reminders fire a **fixed 30 minutes before** the due time. No per-task or global lead setting. Date-only tasks (no time) fire at the morning-briefing hour on the due day.
- **D-02:** Debt-due and recurring-payment (bill/subscription) reminders fire **1 day before the due date at 09:00**, once. No repeat for overdue debts.
- **D-03:** Morning briefing defaults to **08:00**, time **user-configurable** in notification prefs. Body: count of tasks due today + top 3 titles. **Skipped on days with nothing due.**
- **D-04:** Recurring-task reminders schedule the **next occurrence only**; reschedule when an occurrence is completed and on app start. Keeps usage under the iOS 64-notification cap.

### Budget and goal alerts
- **D-05:** Budget alerts are evaluated **on transaction save/edit** (app open), not by a scheduled job. Thresholds 80% and 100% each fire **at most once per category per calendar month**. Fired state must be persisted so it survives restarts.
- **D-06:** Goal off-track = saved amount is more than **10% below linear expected progress** between goal creation and deadline. Evaluated on app open and by a **weekly scheduled check (Mon 09:00)**; max one alert per goal per week. Goals without a deadline are never flagged.

### Quotes and quiet hours
- **D-07:** Motivational quotes are **bundled, in PT and EN**, following the app locale. Each joins an opening for the hour, weekday, part of the month or season with a piece of advice that suits the moment, which gives **over 10,000 per language**. The season follows the hemisphere of the device's time zone. Default **OFF**. User picks **daily or weekly** plus a time, or **random** (varying days and hours, about every 3 days). Pre-schedule the next 7.
- **D-08:** Quiet hours default **22:00-07:00**, configurable. A notification landing inside the window is **deferred to the window end** (not dropped), for all types including the morning briefing if its time falls inside.
- **D-09:** Notification preferences live on their own page and cubit, opened from Settings. Stored in SharedPreferences.

### Backup and import
- **D-10:** **JSON** is the full, versioned backup/restore format (every collection in one file). **CSV** is exported **one file per entity** (tasks, transactions, budgets, goals, debts, recurring payments) and is also importable (DATA-04). CSV decimals are locale-aware.
- **D-11:** Import is **replace-all, atomic**: automatic safety backup first, then wipe + load in a single Isar transaction. A failed import leaves the database unchanged. A confirmation screen shows record counts and date range before commit.
- **D-12:** Exports are written to a **user-chosen location via file_picker** (no share_plus, to avoid routing data to other apps). The pre-import safety backup goes to the **app-private documents directory** (keep last 3); its path is shown if import fails.

- **D-13:** `android:allowBackup` is set to **false** with exclusion rules, so Android Auto Backup never uploads the Isar DB or safety backups to Google Drive. State it in the privacy text; reinstall requires restoring from an exported JSON.
- **D-14:** CSV import replaces **only the entity collections for which a file was supplied** (multi-file pick), within the same safety-backup + single-transaction flow. A single-file import never touches other collections.
- **D-15:** goal off-track tolerance is 10 percentage points; JSON export includes soft-deleted rows, CSV exports active rows only; `RecurringPayment.nextDueDate` is advanced in memory for scheduling only (no DB write); import confirmation date range is min..max record `createdAt` plus `exportedAt`.

</decisions>
