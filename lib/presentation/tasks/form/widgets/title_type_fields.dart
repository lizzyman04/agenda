import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';

/// The title, and whether this is a task or a project. A subtask stays one.
class TitleTypeFields extends StatelessWidget {
  const TitleTypeFields({
    required this.titleController,
    required this.isEditing,
    required this.itemType,
    required this.onItemTypeChanged,
    super.key,
  });

  final TextEditingController titleController;
  final bool isEditing;
  final ItemType itemType;
  final ValueChanged<ItemType> onItemTypeChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        FormInput(
          controller: titleController,
          label: l10n.fieldTitle,
          hint: l10n.gtdQ1,
          autofocus: !isEditing,
          maxLines: 3,
          style: Theme.of(context).textTheme.titleLarge,
          validator:
              (value) =>
                  value == null || value.trim().isEmpty
                      ? l10n.fieldTitleRequired
                      : null,
        ),
        if (itemType != ItemType.subtask)
          ChoicePills<ItemType>(
            options: [
              (ItemType.task, l10n.typeTask),
              (ItemType.project, l10n.typeProject),
            ],
            selected: itemType,
            onSelected: onItemTypeChanged,
          ),
      ],
    );
  }
}
