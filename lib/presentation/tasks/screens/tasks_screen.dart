import 'dart:async';

import 'package:agenda/application/onboarding/feature_intro_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/domain/onboarding/app_feature.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:agenda/presentation/tasks/calendar/calendar_screen.dart';
import 'package:agenda/presentation/tasks/screens/day_planner_screen.dart';
import 'package:agenda/presentation/tasks/screens/eisenhower_screen.dart';
import 'package:agenda/presentation/tasks/screens/gtd_screen.dart';
import 'package:agenda/presentation/tasks/screens/task_list_screen.dart';
import 'package:agenda/presentation/tasks/tasks_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The Tarefas tab: one title and five views of the tasks (UX-06).
class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final TextEditingController _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    tasksView.addListener(_changed);
  }

  @override
  void dispose() {
    tasksView.removeListener(_changed);
    _search.dispose();
    super.dispose();
  }

  void _changed() {
    final view = tasksView.value;
    // Every view reads the same list, so a search must not follow into one
    // that does not show it.
    if (view != TasksView.list && _search.text.isNotEmpty) {
      _search.clear();
      unawaited(context.read<TaskListCubit>().search(''));
    }
    if (view == TasksView.calendar) {
      unawaited(
        context.read<FeatureIntroCubit>().markOpened(AppFeature.calendar),
      );
    }
    setState(() {});
  }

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
                  TasksView.calendar: l10n.tasksViewCalendar,
                },
                selected: tasksView.value,
                onSelected: (view) => tasksView.value = view,
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: tasksView.value.index,
                children: [
                  TaskListScreen(search: _search),
                  const EisenhowerScreen(),
                  const DayPlannerScreen(),
                  const GtdScreen(),
                  const CalendarScreen(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
