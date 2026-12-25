import 'dart:async';

import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_reload.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/core/constants/app_constants.dart';
import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/task_routes.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/matrix_board.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/move_task_sheet.dart';
import 'package:agenda/presentation/tasks/widgets/matrix/quadrant_look.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The Matriz view: open tasks by urgency and importance (UX-09).
///
/// Reads tasks from [TaskListCubit]; the quadrant comes from
/// [Item.eisenhowerQuadrant].
class EisenhowerScreen extends StatefulWidget {
  const EisenhowerScreen({super.key});

  @override
  State<EisenhowerScreen> createState() => _EisenhowerScreenState();
}

class _EisenhowerScreenState extends State<EisenhowerScreen> {
  EisenhowerQuadrant? _open;

  Future<void> _askAndMove(Item item) async {
    final to = await showMoveTaskSheet(context, item);
    if (to != null && mounted) await _move(item, to);
  }

  Future<void> _move(Item item, EisenhowerQuadrant to) async {
    final from = item.eisenhowerQuadrant;
    if (from == to) return;
    final cubit = context.read<TaskListCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    if (!await cubit.updateItem(item.inQuadrant(to))) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: AppConstants.undoSnackbarDuration,
          persist: false,
          content: Text(l10n.matrixMoved(to.title(l10n))),
          action: SnackBarAction(
            label: l10n.undo,
            onPressed: () => unawaited(_undo(cubit, item.id, from)),
          ),
        ),
      );
  }

  /// Moves the task back as it is now, so an edit made meanwhile is kept and
  /// a task completed or deleted meanwhile stays so.
  Future<void> _undo(TaskListCubit cubit, int id, EisenhowerQuadrant to) async {
    final now = currentItemsFromState(cubit.state).where((i) => i.id == id);
    if (now.isNotEmpty) await cubit.updateItem(now.first.inQuadrant(to));
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TaskListCubit>().state;
    return Scaffold(
      body: switch (state) {
        TaskListInitial() || TaskListLoading() => const Center(
          child: CircularProgressIndicator(),
        ),
        TaskListError() => Center(
          child: Text(AppLocalizations.of(context).errorLoadFailed),
        ),
        _ => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(14, 4, 14, 20),
          child: MatrixBoard(
            items: currentItemsFromState(state),
            open: _open,
            onOpen: (q) => setState(() => _open = q),
            actions: (
              onOpen: (item) => openItem(context, item),
              onComplete:
                  (item) => unawaited(
                    context.read<TaskListCubit>().completeItem(item),
                  ),
              onMove: (item) => unawaited(_askAndMove(item)),
              onDrop: (item, to) => unawaited(_move(item, to)),
            ),
          ),
        ),
      },
    );
  }
}
