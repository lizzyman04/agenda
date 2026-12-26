import 'dart:async';

import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/task_form_fields_model.dart';
import 'package:agenda/presentation/tasks/form/task_form_pickers.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum _Due { today, tomorrow, other, none }

/// When the task is due: today, tomorrow, a chosen date or never, and the
/// time once there is a date.
class DueFields extends StatelessWidget {
  const DueFields({
    required this.model,
    required this.onModelChanged,
    super.key,
  });

  final TaskFormFieldsModel model;
  final TaskFormFieldsMutator onModelChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final date = model.dueDate;
    final time = model.dueTime;
    final selected = switch (date) {
      null => _Due.none,
      _ when DateUtils.isSameDay(date, today) => _Due.today,
      _ when DateUtils.isSameDay(date, tomorrow) => _Due.tomorrow,
      _ => _Due.other,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormHeading(l10n.fieldDueDate),
        ChoicePills<_Due>(
          options: [
            (_Due.today, l10n.dueToday),
            (_Due.tomorrow, l10n.gtdDeadlineTomorrow),
            (
              _Due.other,
              selected == _Due.other
                  ? DateFormat.yMMMEd(l10n.localeName).format(date!)
                  : l10n.formPickDate,
            ),
            (_Due.none, l10n.noDueDate),
          ],
          selected: selected,
          onSelected:
              (due) => switch (due) {
                _Due.today => onModelChanged((m) => setDueDate(m, today)),
                _Due.tomorrow => onModelChanged((m) => setDueDate(m, tomorrow)),
                _Due.none => onModelChanged((m) => setDueDate(m, null)),
                _Due.other => unawaited(
                  pickTaskDueDate(
                    context: context,
                    model: model,
                    mutator: onModelChanged,
                  ),
                ),
              },
        ),
        if (date != null) ...[
          FormHeading(l10n.fieldDueTime),
          ChoicePills<bool>(
            options: [
              (
                true,
                time == null
                    ? l10n.formPickTime
                    : MaterialLocalizations.of(
                      context,
                    ).formatTimeOfDay(time, alwaysUse24HourFormat: true),
              ),
              (false, l10n.noDueTime),
            ],
            selected: time != null,
            onSelected:
                (pick) =>
                    pick
                        ? unawaited(
                          pickTaskDueTime(
                            context: context,
                            model: model,
                            mutator: onModelChanged,
                          ),
                        )
                        : onModelChanged((m) => m.dueTime = null),
          ),
        ],
      ],
    );
  }
}
