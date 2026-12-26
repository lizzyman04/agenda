---
phase: 06-interface
plan: 06
status: complete
requirements: [UX-09]
---

# 06-06: Finance screens and forms

| Part | Where |
|------|-------|
| Lists | `lib/presentation/finance/screens/`, `widgets/money_row.dart` |
| Goals | `goals/widgets/` |
| Charts | `widgets/dashboard/spending_slices.dart` |
| Forms and sheets | `widgets/form/` |

**Decisions**
- A form closes only once the record is saved.
- With more than eight categories, the charts add up the smallest as "Other", so no colour repeats.
- A new transaction starts as an expense.

**Fixed on the way**
- The goal list ignored linked transactions, so it showed less progress than the goal's page.
- Debt, payment, goal and transaction forms closed even when saving failed.
- The calendar failed to open on a payment or goal with a past date.

**Differs from the sketch:** the number pad has a decimal mark in place of "00".
