import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/task_form_fields_model.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_look.dart';
import 'package:flutter/material.dart';

/// Urgent and important, and the quadrant they lead to.
class MatrixFields extends StatelessWidget {
  const MatrixFields({
    required this.model,
    required this.onModelChanged,
    super.key,
  });

  final TaskFormFieldsModel model;
  final TaskFormFieldsMutator onModelChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final quadrant = switch ((model.isUrgent, model.isImportant)) {
      (true, true) => EisenhowerQuadrant.doNow,
      (false, true) => EisenhowerQuadrant.schedule,
      (true, false) => EisenhowerQuadrant.delegate,
      (false, false) => EisenhowerQuadrant.eliminate,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormHeading(l10n.formMatrixTitle),
        DetailCard(
          children: [
            SwitchListTile(
              title: Text(l10n.fieldUrgent),
              value: model.isUrgent,
              onChanged: (v) => onModelChanged((m) => m.isUrgent = v),
            ),
            SwitchListTile(
              title: Text(l10n.fieldImportant),
              value: model.isImportant,
              onChanged: (v) => onModelChanged((m) => m.isImportant = v),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
          child: Semantics(
            liveRegion: true,
            child: Text(
              l10n.formMatrixGoesTo(quadrant.title(l10n)),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
