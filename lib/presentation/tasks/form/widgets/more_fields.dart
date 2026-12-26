import 'dart:async';

import 'package:agenda/domain/tasks/priority.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/task_form_fields_model.dart';
import 'package:agenda/presentation/tasks/form/task_form_pickers.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:agenda/presentation/tasks/widgets/priority_name.dart';
import 'package:flutter/material.dart';

/// The fields behind "More options": priority, recurrence, description, GTD
/// and the link to a goal or debt.
class MoreFields extends StatelessWidget {
  const MoreFields({
    required this.model,
    required this.onModelChanged,
    required this.descriptionController,
    required this.gtdContextController,
    required this.waitingForController,
    super.key,
  });

  final TaskFormFieldsModel model;
  final TaskFormFieldsMutator onModelChanged;
  final TextEditingController descriptionController;
  final TextEditingController gtdContextController;
  final TextEditingController waitingForController;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final date = model.dueDate;
    final linked = model.linkedGoalTitle ?? model.linkedDebtTitle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormHeading(l10n.fieldPriority),
        ChoicePills<Priority>(
          options: [
            for (final p in Priority.values) (p, priorityName(l10n, p)),
          ],
          selected: model.priority,
          onSelected: (v) => onModelChanged((m) => m.priority = v),
        ),
        // A task repeats from its date, so there must be one.
        if (date != null) ...[
          FormHeading(l10n.recurrence),
          ChoicePills<String?>(
            options: [
              (null, l10n.noRecurrence),
              ('FREQ=DAILY', l10n.daily),
              ('FREQ=WEEKLY', l10n.weekly),
              ('FREQ=MONTHLY;BYMONTHDAY=${date.day}', l10n.monthly),
              ('FREQ=YEARLY', l10n.yearly),
            ],
            selected: model.recurrenceRule,
            onSelected: (v) => onModelChanged((m) => m.recurrenceRule = v),
          ),
        ],
        FormHeading(l10n.formDetails),
        FormInput(
          controller: descriptionController,
          label: l10n.fieldDescription,
          maxLines: 5,
        ),
        const SizedBox(height: 8),
        FormInput(
          controller: gtdContextController,
          label: l10n.fieldGtdContext,
          hint: l10n.formContextHint,
        ),
        const SizedBox(height: 8),
        FormInput(
          controller: waitingForController,
          label: l10n.fieldWaitingFor,
        ),
        const SizedBox(height: 8),
        DetailCard(
          children: [
            ListTile(
              leading: const Icon(Icons.link),
              title: Text(l10n.linkToFinance),
              subtitle: Text(linked ?? l10n.noLink),
              trailing: const Icon(Icons.chevron_right),
              onTap:
                  () => unawaited(
                    pickTaskFinanceLink(
                      context: context,
                      l10n: l10n,
                      model: model,
                      mutator: onModelChanged,
                    ),
                  ),
            ),
          ],
        ),
      ],
    );
  }
}
