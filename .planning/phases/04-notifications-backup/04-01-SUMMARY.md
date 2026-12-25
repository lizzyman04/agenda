---
phase: 04-notifications-backup
plan: 01
status: complete
requirements: [NOTF-01, NOTF-02, NOTF-03, NOTF-04, NOTF-05, NOTF-06, NOTF-07, NOTF-08, NOTF-09, NOTF-10, NOTF-11, DATA-02, DATA-03, DATA-04]
---

# 4. Notifications and Backup: Summary

| Part | Where |
|------|-------|
| Rules | `lib/domain/notifications/`, `lib/domain/backup/` |
| Delivery | `lib/infrastructure/notifications/`, `lib/config/startup/` |
| Backup files | `lib/data/backup/`, `lib/infrastructure/backup/` |
| State | `lib/application/notifications/`, `lib/application/backup/` |
| Screens | `lib/presentation/notifications/`, `lib/presentation/backup/` |

**Tests:** `test/domain/notifications`, `test/infrastructure/notifications`, `test/application/notifications`, `test/data/backup`, `test/application/backup`, `test/presentation/backup`. Checks that need a phone are in `04-UAT.md`.
