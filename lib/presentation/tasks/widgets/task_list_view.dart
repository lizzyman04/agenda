import 'dart:async';

import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/domain/tasks/due_groups.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/app_empty_state.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:agenda/presentation/tasks/widgets/task_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Empty state shown when the task list has no items (UX-04).
///
/// With an empty [searchQuery] it prompts the first task through [onCreate]
/// (the same create flow as the FAB); with a non-empty one it reports that
/// nothing matched the query, with no CTA.
class TaskListEmptyState extends StatelessWidget {
  const TaskListEmptyState({
    required this.l10n,
    required this.searchQuery,
    required this.onCreate,
    super.key,
  });

  final AppLocalizations l10n;
  final String searchQuery;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    if (searchQuery.isNotEmpty) {
      return AppEmptyState(
        icon: Icons.search_off,
        heading: l10n.tasksSearchEmptyTitle,
        body: l10n.tasksSearchEmptyBody(searchQuery),
      );
    }
    return AppEmptyState(
      icon: Icons.task_alt,
      heading: l10n.noTasks,
      body: l10n.tasksEmptyBody,
      ctaLabel: l10n.tasksEmptyCta,
      onCta: onCreate,
    );
  }
}

/// AppBar search field for filtering the task list.
class TaskSearchBar extends StatelessWidget implements PreferredSizeWidget {
  const TaskSearchBar({
    required this.hintText,
    required this.onChanged,
    this.controller,
    super.key,
  });

  final String hintText;
  final ValueChanged<String> onChanged;
  final TextEditingController? controller;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 8),
      child: SearchBar(
        controller: controller,
        hintText: hintText,
        elevation: const WidgetStatePropertyAll(0),
        leading: const Icon(Icons.search),
        onChanged: onChanged,
      ),
    );
  }
}

/// The tasks by when they are due, wired to [TaskListCubit].
class TaskListView extends StatelessWidget {
  const TaskListView({required this.items, required this.onOpen, super.key});

  final List<Item> items;
  final void Function(Item item) onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final rows = <(DueGroup, Item?)>[
      for (final MapEntry(key: group, value: tasks)
          in groupByDue(items, day: DateTime.now()).entries) ...[
        (group, null),
        for (final task in tasks) (group, task),
      ],
    ];
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 20),
      itemCount: rows.length,
      itemBuilder: (context, index) {
        final (group, item) = rows[index];
        if (item == null) {
          return TaskGroupTitle(switch (group) {
            DueGroup.overdue => l10n.dueOverdue,
            DueGroup.today => l10n.dueToday,
            DueGroup.upcoming => l10n.dueUpcoming,
            DueGroup.undated => l10n.dueUndated,
          });
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: TaskCard(
            item: item,
            showDate: group != DueGroup.today,
            overdue: group == DueGroup.overdue,
            onComplete: () => unawaited(completeWithUndo(context, item)),
            onDelete: () => context.read<TaskListCubit>().softDelete(item.id),
            onTap: () => onOpen(item),
          ),
        );
      },
    );
  }
}

/// The title above a group of tasks.
class TaskGroupTitle extends StatelessWidget {
  const TaskGroupTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(8, 14, 8, 10),
    child: Semantics(
      header: true,
      child: Text(text, style: Theme.of(context).textTheme.titleMedium),
    ),
  );
}
