import 'package:agenda/domain/tasks/due_groups.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/widgets/due_text.dart';
import 'package:flutter/material.dart';

/// What the user chose for a slot: an open task, or a new one.
final class TaskChoice {
  const TaskChoice(Item this.item);
  const TaskChoice.create() : item = null;

  /// Null to create a task.
  final Item? item;
}

/// Asks which task goes in a free slot of [size]; null when dismissed.
Future<TaskChoice?> showPickTaskSheet(
  BuildContext context,
  SizeCategory size,
  List<Item> options,
) => showModalBottomSheet<TaskChoice>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => _PickTaskSheet(size, options),
);

class _PickTaskSheet extends StatelessWidget {
  const _PickTaskSheet(this.size, this.options);

  final SizeCategory size;
  final List<Item> options;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final groups = groupByDue(options, day: DateTime.now());
    final tasks = [for (final group in groups.values) ...group];
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.95,
      builder:
          (context, controller) => ListView.builder(
            controller: controller,
            padding: const EdgeInsets.fromLTRB(12, 24, 12, 24),
            itemCount: tasks.length + 2,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
                  child: Semantics(
                    header: true,
                    child: Text(
                      switch (size) {
                        SizeCategory.big => l10n.todayPickBig,
                        SizeCategory.medium => l10n.todayPickMedium,
                        _ => l10n.todayPickSmall,
                      },
                      style: theme.textTheme.headlineSmall,
                    ),
                  ),
                );
              }
              final item = index == 1 ? null : tasks[index - 2];
              final due = item == null ? null : dueText(context, item);
              return ListTile(
                minTileHeight: 56,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                leading: item == null ? const Icon(Icons.add) : null,
                title: Text(item?.title ?? l10n.pickNewTask),
                subtitle: due == null ? null : Text(due),
                onTap:
                    () => Navigator.of(context).pop(
                      item == null
                          ? const TaskChoice.create()
                          : TaskChoice(item),
                    ),
              );
            },
          ),
    );
  }
}
