---
phase: 06-interface
plan: 03
status: complete
requirements: [UX-08]
---

# 06-03: Hiding Balances

| Part | Where |
|------|-------|
| The stored choice | `HideAmountsCubit` |
| The only way to print an amount | `shownAmount` in `amount_visibility.dart` |
| Eye button | Hoje and Finanças |

**Decisions**
- Hidden amounts are always five dots, so their number says nothing.
- Chart shapes and progress bars stay: they show proportions, not amounts.
- A form opened to edit a record shows its amount, because it cannot be edited unseen.

**Found on the way:** the bar chart printed the raw number in its default tooltip; it now goes through `shownAmount`.

**Tests:** full suite, 1366 passed. One test scans `lib/presentation/` for amounts printed past the setting.
