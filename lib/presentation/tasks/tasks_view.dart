import 'package:flutter/foundation.dart';

/// The ways to look at the same tasks.
enum TasksView { list, matrix, planner, gtd, calendar }

/// The view shown in the Tarefas tab.
///
/// Shared like `appTab`, so an introduction can open one from outside.
final ValueNotifier<TasksView> tasksView = ValueNotifier<TasksView>(
  TasksView.list,
);
