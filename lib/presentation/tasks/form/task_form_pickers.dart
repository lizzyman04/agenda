import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/task_form_fields_model.dart';
import 'package:agenda/presentation/tasks/form/widgets/finance_link_sheet.dart';
import 'package:agenda/presentation/tasks/form/widgets/project_sheet.dart';
import 'package:flutter/material.dart';

/// BuildContext-driven picker helpers for the task form, extracted from
/// [TaskFormFields] so that widget can stay under the architecture
/// line-count limit.
///
/// Each helper applies its result through the caller's [mutator] rather than
/// mutating [model] directly, preserving the "screens own state, widgets take
/// data + callbacks" rule documented in `presentation/tasks/form/README.md`.

/// Moves the task to [date]. A monthly rule follows the new day; without a
/// date there is no time and nothing to repeat.
void setDueDate(TaskFormFieldsModel model, DateTime? date) {
  model.dueDate = date;
  if (date == null) {
    model
      ..dueTime = null
      ..recurrenceRule = null;
  } else if (model.recurrenceRule?.startsWith('FREQ=MONTHLY') ?? false) {
    model.recurrenceRule = 'FREQ=MONTHLY;BYMONTHDAY=${date.day}';
  }
}

/// Prompts for the due date.
Future<void> pickTaskDueDate({
  required BuildContext context,
  required TaskFormFieldsModel model,
  required TaskFormFieldsMutator mutator,
}) async {
  // Otherwise the keyboard comes back over the save button.
  FocusManager.instance.primaryFocus?.unfocus();
  final picked = await showDatePicker(
    context: context,
    initialDate: model.dueDate ?? DateTime.now(),
    firstDate: DateTime(2020),
    lastDate: DateTime(2100),
  );
  if (picked != null) mutator((m) => setDueDate(m, picked));
}

/// Prompts for the due time. No-op until a due date exists — a time without
/// a date has nothing to anchor to.
Future<void> pickTaskDueTime({
  required BuildContext context,
  required TaskFormFieldsModel model,
  required TaskFormFieldsMutator mutator,
}) async {
  if (model.dueDate == null) return;
  // Otherwise the keyboard comes back over the save button.
  FocusManager.instance.primaryFocus?.unfocus();
  final picked = await showTimePicker(
    context: context,
    initialTime: model.dueTime ?? TimeOfDay.now(),
  );
  if (picked != null) mutator((m) => m.dueTime = picked);
}

/// Presents [FinanceLinkSheet] and applies the returned selection, following
/// the sheet's pop-not-mutate convention.
Future<void> pickTaskFinanceLink({
  required BuildContext context,
  required AppLocalizations l10n,
  required TaskFormFieldsModel model,
  required TaskFormFieldsMutator mutator,
}) async {
  final selection = await showModalBottomSheet<FinanceLinkSelection>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder:
        (_) => FinanceLinkSheet(
          l10n: l10n,
          activeGoals: model.activeGoals,
          activeDebts: model.activeDebts,
          linkedGoalId: model.linkedGoalId,
          linkedDebtId: model.linkedDebtId,
        ),
  );
  if (selection != null) mutator((m) => m.applyFinanceLink(selection));
}

/// Shows the open projects and moves the task to the one picked.
Future<void> pickTaskProject({
  required BuildContext context,
  required TaskFormFieldsModel model,
  required TaskFormFieldsMutator mutator,
}) async {
  // Otherwise the keyboard comes back over the save button.
  FocusManager.instance.primaryFocus?.unfocus();
  final choice = await showModalBottomSheet<ProjectChoice>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder:
        (_) => ProjectSheet(
          projects: model.projects,
          selectedId: model.parentId,
        ),
  );
  if (choice != null) mutator((m) => m.parentId = choice.id);
}
