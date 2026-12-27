# presentation/finance/widgets/form

The pieces shared by the finance forms and their sheets.

## Responsibility

Lay out the fields, check them and save. What is saved is built in the
`*_form_logic.dart` files of `presentation/finance/`.

## Files

| File | Lines | Role |
|------|------:|------|
| `finance_form_page.dart` | 101 | `FinanceFormPage`: title, fields, optional number pad and the save button; closes only once saved |
| `finance_sheet.dart` | 80 | `FinanceSheet`: a bottom sheet with a few fields, one button and an optional second action |
| `amount_display.dart` | 71 | The amount of a transaction in large figures |
| `number_pad.dart` | 98 | Digits, decimal mark and erase |
| `typed_amount.dart` | 38 | What each key does to the amount, and how it reads in each language |
| `amount_field.dart` | 35 | An amount as a text field, in the other forms |
| `category_strip.dart` | 96 | The categories as pills; one is required |
| `date_pills.dart` | 101 | A date from a few common ones or from the calendar |

## Conventions

- **Every field checks itself** inside the `Form`, so `onSave` and `onSubmit`
  only run with valid values.
- **A failed save keeps the form open**, with everything typed.
- **A sheet owns its controllers** and pops a value; its caller saves it once
  the sheet has closed.

## Upstream dependencies

`core/utils/amount_parser.dart` · `presentation/shared/widgets/` ·
`presentation/tasks/form/widgets/form_primitives.dart` · `generated/l10n/`.
