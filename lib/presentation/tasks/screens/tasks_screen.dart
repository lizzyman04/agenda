import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_filter.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:agenda/presentation/tasks/screens/day_planner_screen.dart';
import 'package:agenda/presentation/tasks/screens/eisenhower_screen.dart';
import 'package:agenda/presentation/tasks/screens/gtd_filter_screen.dart';
import 'package:agenda/presentation/tasks/screens/task_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The ways to look at the same tasks.
enum TasksView { list, matrix, planner, gtd }

/// The Tarefas tab: one title and four views of the tasks (UX-06).
class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  TasksView _view = TasksView.list;

  void _show(TasksView view) => setState(() => _view = view);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 14),
              child: Semantics(
                header: true,
                child: Text(
                  l10n.tasksScreenTitle,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
              child: ViewSwitcher<TasksView>(
                options: {
                  TasksView.list: l10n.tasksViewList,
                  TasksView.matrix: l10n.navEisenhower,
                  TasksView.planner: l10n.tasksViewPlanner,
                  TasksView.gtd: l10n.navGtd,
                },
                selected: _view,
                onSelected: _show,
              ),
            ),
            const _GtdFilterChip(),
            Expanded(
              child: IndexedStack(
                index: _view.index,
                children: [
                  const TaskListScreen(),
                  const EisenhowerScreen(),
                  const DayPlannerScreen(),
                  // Built on each visit, so its contexts are up to date.
                  if (_view == TasksView.gtd)
                    GtdFilterScreen(onDone: () => _show(TasksView.list))
                  else
                    const SizedBox.shrink(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The GTD context that narrows every view, and the way to remove it. Above
/// the views, so it stays in reach when nothing matches.
class _GtdFilterChip extends StatelessWidget {
  const _GtdFilterChip();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<TaskListCubit>();
    final filter = switch (cubit.state) {
      TaskListLoaded(:final filter) => filter,
      TaskListWithPendingUndo(:final filter) => filter,
      _ => TaskListFilter.empty,
    };
    final gtd = filter.gtdContext;
    if (gtd == null) return const SizedBox.shrink();
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
        child: InputChip(
          label: Text(gtd),
          deleteButtonTooltipMessage: AppLocalizations.of(context).clearFilter,
          onDeleted: () => cubit.applyFilter(TaskListFilter.empty),
        ),
      ),
    );
  }
}
