import 'dart:async';

import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/screens/task_form_screen.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:agenda/presentation/tasks/task_delete.dart';
import 'package:agenda/presentation/tasks/widgets/detail/task_detail_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// One task. It can be completed, edited and deleted from here.
class TaskDetailScreen extends StatefulWidget {
  const TaskDetailScreen({required this.item, super.key});

  final Item item;

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  late Item _item = widget.item;

  void _toggle() {
    toggleTask(context, _item);
    final done = !_item.isCompleted;
    setState(
      () =>
          _item = _item.copyWith(
            isCompleted: done,
            completedAt: done ? DateTime.now() : null,
          ),
    );
  }

  void _edit() => unawaited(
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder:
            (_) => BlocProvider.value(
              value: context.read<TaskListCubit>(),
              child: TaskFormScreen(item: _item),
            ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // A finished recurring task stays finished: its next date exists.
    final fixed = _item.isCompleted && _item.recurrenceRule != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.taskDetailTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: l10n.deleteButton,
            onPressed: () => unawaited(confirmDeleteItem(context, _item)),
          ),
        ],
      ),
      body: TaskDetailBody(
        item: _item,
        onEdit: _edit,
        onToggle: fixed ? null : _toggle,
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(14, 8, 14, 14),
        child: FilledButton.icon(
          onPressed: _edit,
          icon: const Icon(Icons.edit_outlined),
          label: Text(l10n.editButton),
        ),
      ),
    );
  }
}
