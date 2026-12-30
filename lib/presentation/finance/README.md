# presentation/finance

Presentation slice for the **money half** of the app: the Resumo
dashboard, transactions, budgets, debts, recurring payments, and savings
goals.

## Responsibility

Rendering and interaction for finance. No money rules: entity arithmetic
lives in `domain/finance/`, orchestration in `application/finance/`, and
cent parsing/formatting in `core/utils/`.

This directory is **not** a pure umbrella — it holds the form-logic files
listed below, which is the convention this slice establishes: *load and
save logic for a finance form lives beside the slice as a plain function
file, not inside the screen.*

## Layout

```
finance/
├── (this directory)  per-form load/save logic + the transaction form model
├── screens/   route-level widgets for transactions, budgets, debts,
│               recurring payments, and the dashboard
├── widgets/   shared finance widgets, plus one subdirectory per entity
│               for that entity's form/list pieces
└── goals/     the savings-goals sub-slice (its own screens/ and widgets/)
```

Every subdirectory has its own README with a file/role table.

### finance/ (top level)

| File | Lines | Role |
|------|------:|------|
| `transaction_form_logic.dart` | 90 | Loads the categories and open goals, builds the `Transaction` to save and resolves a category name |
| `transaction_form_model.dart` | 42 | `TransactionFormModel`: what is filled in on the transaction form, apart from the note |
| `recurring_payment_form_logic.dart` | 63 | Loads the categories of a type and builds the `RecurringPayment` to save |
| `debt_form_logic.dart` | 46 | Builds the `Debt` to persist from validated field values, including the `isPaid: false` create-default |
| `goal_form_logic.dart` | 36 | Builds the `SavingsGoal` to persist — a brand-new goal on create, a `copyWith` of the original on edit |

## Conventions in this slice

- **Form logic is a plain function file, not a method on the screen.**
  Each `*_form_logic.dart` is widget-free and `BuildContext`-free, so the
  create/edit branching can be reasoned about — and tested — without
  pumping a frame. The shared fields are in
  `widgets/form/`.
- **Mutable field state is one model object.** Screens hold controllers;
  everything else (`selected*`, `all*`, `loading*`) collapses into a form
  model, which is what keeps each screen under the 150-line cap.
- **Amounts are integer cents.** Parsing and formatting go through
  `core/utils/amount_parser.dart` and `amount_formatter.dart`; no screen
  does its own arithmetic on a string.
- **Screens own cubits; widgets never do.**

## Upstream dependencies

`application/finance/` (all six cubit families and their states) ·
`domain/finance/` (all six entity folders) · `core/utils/`
(amount parser/formatter) · `config/theme/agenda_colors.dart` ·
`generated/l10n/` · `config/di/injection.dart`.
