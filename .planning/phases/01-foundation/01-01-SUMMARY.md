---
phase: 01-foundation
plan: 01
status: complete
requirements: [DATA-01, UX-02]
---

# 1. Foundation: Summary

| Part | Where |
|------|-------|
| Database | `lib/data/database/` |
| Dependency injection | `lib/config/di/` |
| Languages | `lib/config/l10n/`, `lib/application/shared/locale/` |
| Result and failures | `lib/core/failures/` |
| Architecture guard | `tool/check_architecture.dart` |
| CI | `.github/workflows/ci.yml` |

**Tests:** `test/core`, `test/config`, `test/data/database`, `test/l10n`, `test/tool`.
