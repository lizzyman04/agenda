import 'package:agenda/application/tasks/project/project_cubit.dart';
import 'package:agenda/application/tasks/project/project_state.dart';
import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/screens/task_form_screen.dart';
import 'package:agenda/presentation/tasks/screens/project_screen.dart';
import 'package:agenda/presentation/tasks/screens/task_detail_screen.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/app_fonts.dart';
import '../../support/fake_projects.dart';
import '../../support/screen_check.dart';

class _Tasks extends MockCubit<TaskListState> implements TaskListCubit {}

class _Project extends MockCubit<ProjectState> implements ProjectCubit {}

Item _item(
  int id,
  String title, {
  ItemType type = ItemType.subtask,
  bool done = false,
  String? rule,
}) => Item(
  id: id,
  type: type,
  title: title,
  description: 'Inclui preços, prazos e condições de pagamento.',
  sizeCategory: SizeCategory.medium,
  dueDate: DateTime(2026, 3, 10),
  dueTimeMinutes: 870,
  gtdContext: '@computador',
  isUrgent: true,
  isImportant: true,
  isCompleted: done,
  recurrenceRule: rule,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

final _open = _item(1, 'Pedir orçamentos');
final _done = _item(2, 'Medir a cozinha', done: true);
final _project = ProjectLoaded(
  project: _item(10, 'Renovar a cozinha', type: ItemType.project),
  subtasks: [_done, _open],
  completedCount: 1,
  totalCount: 2,
);

class _Goals extends Mock implements GoalRepository {}

class _Debts extends Mock implements DebtRepository {}

void main() {
  setUpAll(() async {
    registerFallbackValue(_open);
    await loadAppFonts();
  });

  late _Tasks tasks;
  late _Project project;

  setUp(() {
    tasks = _Tasks();
    project = _Project();
    final goals = _Goals();
    final debts = _Debts();
    when(goals.getActiveGoals).thenAnswer((_) async => const Success([]));
    when(debts.getDebts).thenAnswer((_) async => const Success([]));
    getIt
      ..registerSingleton<GoalRepository>(goals)
      ..registerSingleton<ItemRepository>(fakeProjects())
      ..registerSingleton<DebtRepository>(debts);
    addTearDown(getIt.reset);
    when(() => tasks.state).thenReturn(const TaskListLoaded(items: []));
    when(() => tasks.completeItem(any())).thenAnswer((_) async {});
    when(() => tasks.updateItem(any())).thenAnswer((_) async => true);
    when(() => tasks.softDelete(any())).thenAnswer((_) async {});
    when(() => project.state).thenReturn(_project);
    when(() => project.loadProject(any())).thenAnswer((_) async {});
    when(() => project.deleteSubtask(any())).thenAnswer((_) async {});
    when(() => project.restoreSubtask(any())).thenAnswer((_) async {});
  });

  Future<AppLocalizations> pump(
    WidgetTester tester,
    Widget page, {
    Size size = const Size(375, 780),
    double text = 1,
    Locale locale = const Locale('pt', 'BR'),
    ThemeData? theme,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<TaskListCubit>.value(value: tasks),
          BlocProvider<ProjectCubit>.value(value: project),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: theme ?? AgendaTheme.light,
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder:
              (context, child) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: TextScaler.linear(text)),
                child: child!,
              ),
          home: page,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return AppLocalizations.of(tester.element(find.byType(Scaffold).first));
  }

  testWidgets('the detail completes a task and reopens it', (tester) async {
    final l10n = await pump(tester, TaskDetailScreen(item: _open));
    await tester.tap(find.bySemanticsLabel(l10n.todayComplete(_open.title)));
    await tester.pumpAndSettle();
    verify(() => tasks.completeItem(_open)).called(1);

    await tester.tap(find.bySemanticsLabel(l10n.todayReopen(_open.title)));
    final back =
        verify(() => tasks.updateItem(captureAny())).captured.single as Item;
    expect(back.isCompleted, isFalse);
    expect(back.completedAt, isNull);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('a recurring task completes once', (tester) async {
    final l10n = await pump(
      tester,
      TaskDetailScreen(item: _item(3, 'Regar', rule: 'FREQ=DAILY')),
    );
    await tester.tap(find.bySemanticsLabel(l10n.todayComplete('Regar')));
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel(l10n.todayReopen('Regar')), findsNothing);
  });

  testWidgets('a project lists open subtasks first and toggles them', (
    tester,
  ) async {
    final l10n = await pump(tester, const ProjectScreen(projectId: 10));

    expect(find.text(l10n.subtasksProgress(1, 2)), findsOneWidget);
    expect(
      tester.getTopLeft(find.text(_open.title)).dy,
      lessThan(tester.getTopLeft(find.text(_done.title)).dy),
    );
    await tester.tap(find.bySemanticsLabel(l10n.todayReopen(_done.title)));
    final back =
        verify(() => tasks.updateItem(captureAny())).captured.single as Item;
    expect(back.isCompleted, isFalse);
    await tester.tap(find.bySemanticsLabel(l10n.todayComplete(_open.title)));
    // Through the task list, which creates the next date of a recurring one.
    verify(() => tasks.completeItem(_open)).called(1);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('a new subtask gets the whole form, in its project', (
    tester,
  ) async {
    await getIt.unregister<ItemRepository>();
    getIt.registerSingleton<ItemRepository>(
      fakeProjects([_project.project]),
    );
    when(() => tasks.createItem(any())).thenAnswer((_) async => true);
    final l10n = await pump(
      tester,
      const ProjectScreen(projectId: 10),
      size: const Size(375, 2400),
    );
    await tester.tap(find.text(l10n.addSubtask));
    await tester.pumpAndSettle();
    expect(find.text('Renovar a cozinha'), findsOneWidget);
    expect(find.text(l10n.typeTask), findsNothing);

    await tester.enterText(find.byType(TextFormField).first, 'Pintar');
    await tester.tap(find.text(l10n.gtdDeadlineTomorrow));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.saveButton));
    await tester.pumpAndSettle();
    final saved =
        verify(() => tasks.createItem(captureAny())).captured.single as Item;
    expect(saved.type, ItemType.subtask);
    expect(saved.parentId, 10);
    expect(saved.dueDate, isNotNull);
  });

  testWidgets('a subtask opens, and a deleted one comes back', (tester) async {
    final l10n = await pump(tester, const ProjectScreen(projectId: 10));
    await tester.drag(find.text(_open.title), const Offset(-600, 0));
    await tester.pumpAndSettle();
    verify(() => project.deleteSubtask(1)).called(1);
    await tester.tap(find.text(l10n.undo));
    await tester.pumpAndSettle();
    verify(() => project.restoreSubtask(1)).called(1);

    await tester.tap(find.text(_open.title));
    await tester.pumpAndSettle();
    expect(find.byType(TaskDetailScreen), findsOneWidget);
  });

  testWidgets('a project can be deleted from its page', (tester) async {
    final l10n = await pump(
      tester,
      Builder(
        builder:
            (context) => Scaffold(
              body: TextButton(
                onPressed:
                    () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ProjectScreen(projectId: 10),
                      ),
                    ),
                child: const Text('open'),
              ),
            ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(l10n.deleteButton));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, l10n.deleteButton));
    await tester.pumpAndSettle();

    verify(() => tasks.softDelete(10)).called(1);
    expect(find.byType(ProjectScreen), findsNothing);
    expect(find.text(l10n.undo), findsOneWidget);
  });

  testWidgets('the form can be tapped and read aloud', (tester) async {
    await pump(tester, const TaskFormScreen());
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  for (final (name, theme) in [
    ('light', AgendaTheme.light),
    ('dark', AgendaTheme.dark),
  ]) {
    testWidgets('every page can be read and tapped: $name', (tester) async {
      final problems = <String>[];
      for (final (i, page) in [
        TaskDetailScreen(item: _open),
        TaskDetailScreen(item: _done),
        const ProjectScreen(projectId: 10),
        TaskFormScreen(item: _open),
      ].indexed) {
        await pump(tester, page, size: const Size(400, 2400), theme: theme);
        problems.addAll(await screenProblems(tester, '${page.runtimeType} $i'));
      }
      expect(problems, isEmpty, reason: problems.join('\n'));
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('320 px and 200% text do not overflow: $name $locale', (
        tester,
      ) async {
        for (final page in [
          TaskDetailScreen(item: _open),
          const ProjectScreen(projectId: 10),
          TaskFormScreen(item: _open),
        ]) {
          await pump(
            tester,
            page,
            size: const Size(320, 568),
            text: 2,
            locale: locale,
            theme: theme,
          );
          if (page is TaskFormScreen) {
            final more = find.text(
              AppLocalizations.of(
                tester.element(find.byType(TaskFormScreen)),
              ).advancedOptions,
            );
            await tester.ensureVisible(more);
            await tester.tap(more);
            await tester.pumpAndSettle();
          }
          await tester.drag(
            find.byType(Scrollable).first,
            const Offset(0, -3000),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      });
    }
  }
}
