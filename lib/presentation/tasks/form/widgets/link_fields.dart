import 'dart:async';

import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/task_form_fields_model.dart';
import 'package:agenda/presentation/tasks/form/task_form_pickers.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:flutter/material.dart';

/// What the task belongs to: a project, and a goal or debt.
class LinkFields extends StatelessWidget {
  const LinkFields({
    required this.model,
    required this.onModelChanged,
    super.key,
  });

  final TaskFormFieldsModel model;
  final TaskFormFieldsMutator onModelChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final parent = model.projects.where((p) => p.project.id == model.parentId);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormHeading(l10n.formLinks),
        DetailCard(
          children: [
            if (model.itemType != ItemType.project && model.projects.isNotEmpty)
              ListTile(
                leading: const Icon(Icons.folder_outlined),
                title: Text(l10n.projectScreenTitle),
                subtitle: Text(
                  parent.isEmpty
                      ? l10n.projectNone
                      : parent.first.project.title,
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap:
                    () => unawaited(
                      pickTaskProject(
                        context: context,
                        model: model,
                        mutator: onModelChanged,
                      ),
                    ),
              ),
            ListTile(
              leading: const Icon(Icons.savings_outlined),
              title: Text(l10n.linkGoalOrDebt),
              subtitle: Text(
                model.linkedGoalTitle ?? model.linkedDebtTitle ?? l10n.noLink,
              ),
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
