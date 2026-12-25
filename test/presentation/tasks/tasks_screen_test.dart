import 'package:agenda/application/tasks/day_planner/day_planner_cubit.dart';
import 'package:agenda/application/tasks/day_planner/day_planner_state.dart';
import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_filter.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/screens/tasks_screen.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _Tasks extends MockCubit<TaskListState> implements TaskListCubit {}

class _Planner extends MockCubit<DayPlannerState> implements DayPlannerCubit {}

void main() {
  late _Tasks tasks;
  late _Planner planner;

  setUp(() {
    tasks = _Tasks();
    planner = _Planner();
    when(() => tasks.start()).thenAnswer((_) async {});
    when(
      () => tasks.applyFilter(TaskListFilter.empty),
    ).thenAnswer((_) async {});
    when(() => planner.state).thenReturn(const DayPlannerState());
  });

  Future<AppLocalizations> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<TaskListCubit>.value(value: tasks),
          BlocProvider<DayPlannerCubit>.value(value: planner),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TasksScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return AppLocalizations.of(tester.element(find.byType(TasksScreen)));
  }

  testWidgets('a GTD filter that matches nothing can be removed, in any view', (
    tester,
  ) async {
    when(() => tasks.state).thenReturn(
      const TaskListLoaded(
        items: [],
        filter: TaskListFilter(gtdContext: '@casa'),
      ),
    );
    final l10n = await pump(tester);
    expect(find.text('@casa'), findsOneWidget);

    await tester.tap(find.text(l10n.navEisenhower));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(l10n.clearFilter));

    verify(() => tasks.applyFilter(TaskListFilter.empty)).called(1);
  });

  testWidgets('without a filter there is no chip', (tester) async {
    when(() => tasks.state).thenReturn(const TaskListLoaded(items: []));
    await pump(tester);

    expect(find.byType(InputChip), findsNothing);
  });
}
