import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/task_form_fields_model.dart';
import 'package:agenda/presentation/tasks/form/widgets/due_fields.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:agenda/presentation/tasks/form/widgets/gtd_guide_card.dart';
import 'package:agenda/presentation/tasks/form/widgets/link_fields.dart';
import 'package:agenda/presentation/tasks/form/widgets/matrix_fields.dart';
import 'package:agenda/presentation/tasks/form/widgets/more_fields.dart';
import 'package:agenda/presentation/tasks/form/widgets/title_type_fields.dart';
import 'package:flutter/material.dart';

/// The body of the task form. [model] is read here; every change goes through
/// [onModelChanged], which the screen wraps in `setState`.
class TaskFormFields extends StatelessWidget {
  const TaskFormFields({
    required this.model,
    required this.onModelChanged,
    required this.titleController,
    required this.descriptionController,
    required this.gtdContextController,
    required this.waitingForController,
    required this.isEditing,
    required this.onOpenGtdGuide,
    super.key,
  });

  final TaskFormFieldsModel model;
  final TaskFormFieldsMutator onModelChanged;
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController gtdContextController;
  final TextEditingController waitingForController;
  final bool isEditing;
  final VoidCallback onOpenGtdGuide;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final more = model.advancedExpanded;
    // Not a lazy list: the title must validate even when scrolled away.
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TitleTypeFields(
            titleController: titleController,
            isEditing: isEditing,
            itemType: model.savedType,
            onItemTypeChanged: (v) => onModelChanged((m) => m.itemType = v),
          ),
          if (!isEditing) ...[
            const SizedBox(height: 10),
            GtdGuideCard(onTap: onOpenGtdGuide),
          ],
          FormHeading(l10n.fieldSize),
          ChoicePills<SizeCategory>(
            options: [
              (SizeCategory.big, l10n.sizeBig),
              (SizeCategory.medium, l10n.sizeMedium),
              (SizeCategory.small, l10n.sizeSmall),
              (SizeCategory.none, l10n.sizeNone),
            ],
            selected: model.sizeCategory,
            onSelected: (v) => onModelChanged((m) => m.sizeCategory = v),
          ),
          DueFields(model: model, onModelChanged: onModelChanged),
          LinkFields(model: model, onModelChanged: onModelChanged),
          MatrixFields(model: model, onModelChanged: onModelChanged),
          const SizedBox(height: 20),
          Semantics(
            expanded: more,
            child: FilledButton.tonal(
              style: FilledButton.styleFrom(
                backgroundColor:
                    Theme.of(context).colorScheme.surfaceContainerHighest,
                foregroundColor: Theme.of(context).colorScheme.onSurface,
              ),
              onPressed:
                  () => onModelChanged((m) => m.advancedExpanded = !more),
              child: Text(more ? l10n.formFewerOptions : l10n.advancedOptions),
            ),
          ),
          if (more)
            MoreFields(
              model: model,
              onModelChanged: onModelChanged,
              descriptionController: descriptionController,
              gtdContextController: gtdContextController,
              waitingForController: waitingForController,
            ),
        ],
      ),
    );
  }
}
