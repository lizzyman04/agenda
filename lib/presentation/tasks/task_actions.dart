import 'dart:async';

import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/application/tasks/today/today_cubit.dart';
import 'package:agenda/application/tasks/today/today_state.dart';
import 'package:agenda/core/constants/app_constants.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/task_routes.dart';
import 'package:agenda/presentation/tasks/widgets/pick_task_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Completes [item], or opens it again.
void toggleTask(BuildContext context, Item item) {
  final tasks = context.read<TaskListCubit>();
  unawaited(
    item.isCompleted
        ? tasks.updateItem(item.copyWith(isCompleted: false, completedAt: null))
        : tasks.completeItem(item),
  );
}

/// Completes [item] where it then leaves the screen, so with undo. A
/// recurring task has none: its next date already exists.
Future<void> completeWithUndo(BuildContext context, Item item) async {
  final tasks = context.read<TaskListCubit>();
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  await tasks.completeItem(item);
  if (item.recurrenceRule != null || tasks.state is TaskListError) return;
  offerUndo(
    messenger,
    l10n,
    l10n.taskCompleted,
    () => tasks.updateItem(item),
  );
}

/// Fills a free 1-3-5 slot of today with an open task or a new one.
Future<void> fillSlot(BuildContext context, SizeCategory size) async {
  final options = await context.read<TodayCubit>().candidates();
  if (!context.mounted) return;
  final choice =
      options.isEmpty
          ? const TaskChoice.create()
          : await showPickTaskSheet(context, size, options);
  if (choice == null || !context.mounted) return;
  final item = choice.item;
  if (item == null) {
    return openTaskForm(context, draft: todayDraft(size: size));
  }
  await _placeToday(context, item, size);
}

/// Gives [item] the [size] and, unless it is already due, today's date.
Future<void> _placeToday(
  BuildContext context,
  Item item,
  SizeCategory size,
) async {
  final tasks = context.read<TaskListCubit>();
  final today = context.read<TodayCubit>();
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final now = DateTime.now();
  final day = DateTime(now.year, now.month, now.day);
  final due = item.dueDate;
  final late = due != null && due.isBefore(day);
  final placed = item.copyWith(
    sizeCategory: size,
    dueDate: late ? due : day,
  );
  if (!await tasks.updateItem(placed)) return;
  offerUndo(messenger, l10n, l10n.slotPlaced(item.title), () async {
    // As it is now, so an edit or a completion made meanwhile is kept.
    final state = today.state;
    final found =
        state is TodayLoaded
            ? state.plan.all.where((i) => i.id == item.id && !i.isCompleted)
            : const <Item>[];
    if (found.isEmpty) return;
    await tasks.updateItem(
      found.first.copyWith(sizeCategory: item.sizeCategory, dueDate: due),
    );
  });
}

/// Shows [message] with a way back for a few seconds.
void offerUndo(
  ScaffoldMessengerState messenger,
  AppLocalizations l10n,
  String message,
  Future<void> Function() undo,
) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: AppConstants.undoSnackbarDuration,
        persist: false,
        content: Text(message),
        action: SnackBarAction(
          label: l10n.undo,
          onPressed: () => unawaited(undo()),
        ),
      ),
    );
}
