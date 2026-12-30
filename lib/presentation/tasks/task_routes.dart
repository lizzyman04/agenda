import 'dart:async';

import 'package:agenda/application/tasks/project/project_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/presentation/tasks/form/screens/task_form_screen.dart';
import 'package:agenda/presentation/tasks/screens/project_screen.dart';
import 'package:agenda/presentation/tasks/screens/task_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Opens the form for a new task, prefilled from [draft].
void openTaskForm(BuildContext context, {Item? draft}) =>
    _push(context, TaskFormScreen(draft: draft));

/// Opens the form to edit [item].
void openEditForm(BuildContext context, Item item) =>
    _push(context, TaskFormScreen(item: item));

/// Opens [item]: a project on its own screen, anything else on the detail.
void openItem(BuildContext context, Item item) {
  if (item.type != ItemType.project) {
    return _push(context, TaskDetailScreen(item: item));
  }
  _push(
    context,
    BlocProvider<ProjectCubit>(
      create: (_) => getIt<ProjectCubit>(),
      child: ProjectScreen(projectId: item.id),
    ),
  );
}

/// An unsaved task due today, for a form opened from Hoje.
Item todayDraft({SizeCategory size = SizeCategory.medium}) {
  final now = DateTime.now();
  return Item(
    id: 0,
    type: ItemType.task,
    title: '',
    sizeCategory: size,
    dueDate: DateTime(now.year, now.month, now.day),
    createdAt: now,
    updatedAt: now,
  );
}

/// An unsaved task of the project [projectId].
Item subtaskDraft(int projectId) => todayDraft().copyWith(
  type: ItemType.subtask,
  parentId: projectId,
  dueDate: null,
);

/// An unsaved task due on [day], at [minutes] since midnight if given, for a
/// form opened from the calendar.
Item draftOn(DateTime day, {int? minutes}) => todayDraft().copyWith(
  dueDate: day,
  dueTimeMinutes: minutes,
);

/// Pushes [screen] with the caller's [TaskListCubit].
void _push(BuildContext context, Widget screen) {
  final cubit = context.read<TaskListCubit>();
  unawaited(
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(value: cubit, child: screen),
      ),
    ),
  );
}
