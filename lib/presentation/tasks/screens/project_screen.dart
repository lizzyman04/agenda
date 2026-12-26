import 'dart:async';

import 'package:agenda/application/tasks/project/project_cubit.dart';
import 'package:agenda/application/tasks/project/project_state.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:agenda/presentation/tasks/task_delete.dart';
import 'package:agenda/presentation/tasks/task_routes.dart';
import 'package:agenda/presentation/tasks/widgets/add_subtask_sheet.dart';
import 'package:agenda/presentation/tasks/widgets/project_header.dart';
import 'package:agenda/presentation/tasks/widgets/task_card.dart';
import 'package:agenda/presentation/today/widgets/empty_slot.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// One project: its progress and its subtasks, the open ones first.
class ProjectScreen extends StatefulWidget {
  const ProjectScreen({required this.projectId, super.key});

  final int projectId;

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(context.read<ProjectCubit>().loadProject(widget.projectId));
  }

  void _add() {
    final cubit = context.read<ProjectCubit>();
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder:
            (_) => AddSubtaskSheet(projectId: widget.projectId, cubit: cubit),
      ),
    );
  }

  Future<void> _delete(Item subtask) async {
    final cubit = context.read<ProjectCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    await cubit.deleteSubtask(subtask.id);
    if (cubit.state is ProjectError) return;
    offerUndo(
      messenger,
      l10n,
      l10n.taskDeleted,
      () => cubit.restoreSubtask(subtask.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.watch<ProjectCubit>();
    final state = cubit.state;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.projectScreenTitle),
        actions: [
          if (state is ProjectLoaded) ...[
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: l10n.editButton,
              onPressed: () => openEditForm(context, state.project),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.deleteButton,
              onPressed:
                  () => unawaited(confirmDeleteItem(context, state.project)),
            ),
          ],
        ],
      ),
      body: switch (state) {
        ProjectInitial() || ProjectLoading() => const Center(
          child: CircularProgressIndicator(),
        ),
        ProjectError() => Center(child: Text(l10n.errorLoadFailed)),
        ProjectLoaded(:final subtasks) => ListView(
          padding: const EdgeInsets.fromLTRB(14, 4, 14, 24),
          children: [
            ProjectHeader(state),
            const SizedBox(height: 12),
            for (final subtask in [
              ...subtasks.where((s) => !s.isCompleted),
              ...subtasks.where((s) => s.isCompleted),
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: TaskCard(
                  item: subtask,
                  onComplete: () => unawaited(cubit.toggleSubtask(subtask)),
                  onDelete: () => unawaited(_delete(subtask)),
                  onTap: () => openItem(context, subtask),
                ),
              ),
            EmptySlot(
              label: l10n.addSubtask,
              minHeight: 56,
              radius: 20,
              onTap: _add,
            ),
          ],
        ),
      },
    );
  }
}
