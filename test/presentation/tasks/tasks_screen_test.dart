import 'package:agenda/application/onboarding/feature_intro_cubit.dart';
import 'package:agenda/application/tasks/calendar/calendar_cubit.dart';
import 'package:agenda/application/tasks/calendar/calendar_state.dart';
import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/application/tasks/today/today_cubit.dart';
import 'package:agenda/application/tasks/today/today_state.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/domain/tasks/calendar/calendar_view.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/domain/tasks/today_plan.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/screens/tasks_screen.dart';
import 'package:agenda/presentation/tasks/tasks_view.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/app_fonts.dart';
import '../../support/feature_intro_fake.dart';
import '../../support/screen_check.dart';

class _Tasks extends MockCubit<TaskListState> implements TaskListCubit {}

class _Today extends MockCubit<TodayState> implements TodayCubit {}

final _now = DateTime.now();
final _day = DateTime(_now.year, _now.month, _now.day);

Item _item(
  int id,
  String title, {
  int? inDays,
  int? time,
  String? context,
  String? waiting,
  String? rule,
  SizeCategory size = SizeCategory.none,
}) => Item(
  id: id,
  type: ItemType.task,
  title: title,
  sizeCategory: size,
  dueDate:
      inDays == null ? null : DateTime(_day.year, _day.month, _day.day + inDays),
  dueTimeMinutes: time,
  gtdContext: context,
  waitingFor: waiting,
  recurrenceRule: rule,
  createdAt: _now,
  updatedAt: _now,
);

final _items = [
  _item(1, 'Enviar relatório de vendas', inDays: -1, context: '@computador'),
  _item(2, 'Ligar ao contabilista', inDays: 0, time: 1020, context: '@telefone'),
  _item(3, 'Comprar pão', inDays: 0),
  _item(4, 'Rever contrato do escritório', inDays: 3, time: 600),
  _item(5, 'Orçamento da cozinha', waiting: 'Marta', context: '@casa'),
];

class _Calendar extends MockCubit<CalendarState> implements CalendarCubit {}

void main() {
  setUpAll(() async {
    registerFallbackValue(_items.first);
    await loadAppFonts();
  });

  late _Tasks tasks;
  late _Today today;
  late _Calendar calendar;
  late MockFeatureIntroCubit intros;

  setUp(() {
    tasks = _Tasks();
    today = _Today();
    calendar = _Calendar();
    intros = quietFeatureIntro();
    tasksView.value = TasksView.list;
    when(() => calendar.start()).thenAnswer((_) async {});
    when(() => calendar.state).thenReturn(
      CalendarState(view: CalendarView.week, day: _day, now: _now),
    );
    when(() => tasks.start()).thenAnswer((_) async {});
    when(() => tasks.search(any())).thenAnswer((_) async {});
    when(() => tasks.completeItem(any())).thenAnswer((_) async {});
    when(() => tasks.updateItem(any())).thenAnswer((_) async => true);
    when(() => tasks.state).thenReturn(TaskListLoaded(items: _items));
    when(() => today.state).thenReturn(
      TodayLoaded(day: _now, plan: TodayPlan.of(_items, day: _now)),
    );
    when(() => today.candidates()).thenAnswer((_) async => [_items[3]]);
  });

  Future<AppLocalizations> pump(
    WidgetTester tester, {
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
          BlocProvider<TodayCubit>.value(value: today),
          BlocProvider<CalendarCubit>.value(value: calendar),
          BlocProvider<FeatureIntroCubit>.value(value: intros),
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
          home: const TasksScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return AppLocalizations.of(tester.element(find.byType(TasksScreen)));
  }

  Future<void> open(WidgetTester tester, String view) async {
    await tester.tap(find.text(view));
    await tester.pumpAndSettle();
  }

  testWidgets('the list groups tasks by when they are due', (tester) async {
    final l10n = await pump(tester);

    double top(String text) => tester.getTopLeft(find.text(text)).dy;
    expect(top(l10n.dueOverdue), lessThan(top(_items[0].title)));
    expect(top(_items[0].title), lessThan(top(l10n.dueToday)));
    expect(top(l10n.dueToday), lessThan(top(_items[1].title)));
    expect(top(_items[2].title), lessThan(top(l10n.dueUpcoming)));
    expect(top(l10n.dueUpcoming), lessThan(top(l10n.dueUndated)));
    expect(find.text('17:00'), findsOneWidget, reason: 'no date for today');
  });

  testWidgets('completing from the list can be undone', (tester) async {
    final l10n = await pump(tester);
    await tester.tap(
      find.bySemanticsLabel(l10n.todayComplete(_items[2].title)),
    );
    await tester.pumpAndSettle();
    verify(() => tasks.completeItem(_items[2])).called(1);

    await tester.tap(find.text(l10n.undo));
    verify(() => tasks.updateItem(_items[2])).called(1);
  });

  testWidgets('completing a recurring task offers no undo', (tester) async {
    when(() => tasks.state).thenReturn(
      TaskListLoaded(
        items: [_item(9, 'Regar', inDays: 0, rule: 'FREQ=DAILY')],
      ),
    );
    final l10n = await pump(tester);
    await tester.tap(find.bySemanticsLabel(l10n.todayComplete('Regar')));
    await tester.pumpAndSettle();

    expect(find.text(l10n.undo), findsNothing);
  });

  testWidgets('a search does not follow into another view', (tester) async {
    final l10n = await pump(tester);
    await tester.enterText(find.byType(TextField), 'pão');
    await open(tester, l10n.navEisenhower);
    verify(() => tasks.search('')).called(1);

    await open(tester, l10n.tasksViewList);
    expect(find.text('pão'), findsNothing);
  });

  testWidgets('GTD groups by context and by who is awaited', (tester) async {
    final l10n = await pump(tester);
    await open(tester, l10n.navGtd);

    expect(find.text(_items[0].title), findsOneWidget);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await tester.scrollUntilVisible(
      find.text(l10n.waitingOn('Marta')),
      200,
      scrollable:
          find
              .byWidgetPredicate(
                (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
              )
              .last,
    );
    await tester.drag(find.text(l10n.waitingOn('Marta')), const Offset(0, 900));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ChoiceChip, '@casa'));
    await tester.pumpAndSettle();
    expect(find.text(_items[4].title), findsOneWidget);
    expect(find.text(_items[0].title), findsNothing);
  });

  testWidgets('GTD explains itself without contexts', (tester) async {
    when(() => tasks.state).thenReturn(TaskListLoaded(items: [_items[2]]));
    final l10n = await pump(tester);
    await open(tester, l10n.navGtd);

    expect(find.text(l10n.noGtdContexts), findsOneWidget);
  });

  testWidgets('1-3-5: an existing task takes a slot today, with undo', (
    tester,
  ) async {
    final l10n = await pump(tester);
    await open(tester, l10n.tasksViewPlanner);
    await tester.tap(find.text(l10n.todayPickBig));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_items[3].title));
    await tester.pumpAndSettle();

    final placed =
        verify(() => tasks.updateItem(captureAny())).captured.single as Item;
    expect(placed.id, 4);
    expect(placed.sizeCategory, SizeCategory.big);
    expect(placed.dueDate, _day);
    expect(placed.dueTimeMinutes, 600);

    when(() => today.state).thenReturn(
      TodayLoaded(day: _now, plan: TodayPlan.of([placed], day: _now)),
    );
    await tester.tap(find.text(l10n.undo));
    final back =
        verify(() => tasks.updateItem(captureAny())).captured.single as Item;
    expect(back.sizeCategory, SizeCategory.none);
    expect(back.dueDate, _items[3].dueDate);
  });

  testWidgets('1-3-5: an overdue task keeps its date', (tester) async {
    when(() => today.candidates()).thenAnswer((_) async => [_items[0]]);
    final l10n = await pump(tester);
    await open(tester, l10n.tasksViewPlanner);
    await tester.tap(find.text(l10n.todayPickMedium).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text(_items[0].title).last);
    await tester.pumpAndSettle();

    final placed =
        verify(() => tasks.updateItem(captureAny())).captured.single as Item;
    expect(placed.dueDate, _items[0].dueDate);
    expect(placed.sizeCategory, SizeCategory.medium);
  });

  for (final (name, theme) in [
    ('light', AgendaTheme.light),
    ('dark', AgendaTheme.dark),
  ]) {
    testWidgets('every view can be read and tapped: $name', (tester) async {
      final l10n = await pump(
        tester,
        size: const Size(400, 1600),
        theme: theme,
      );
      final problems = await screenProblems(tester, 'list');
      for (final view in [
        l10n.navEisenhower,
        l10n.tasksViewPlanner,
        l10n.navGtd,
        l10n.tasksViewCalendar,
      ]) {
        await open(tester, view);
        problems.addAll(await screenProblems(tester, view));
      }
      expect(problems, isEmpty, reason: problems.join('\n'));
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('320 px and 200% text do not overflow: $name $locale', (
        tester,
      ) async {
        final l10n = await pump(
          tester,
          size: const Size(320, 568),
          text: 2,
          locale: locale,
          theme: theme,
        );
        for (final view in [
          l10n.tasksViewPlanner,
          l10n.navGtd,
          l10n.tasksViewCalendar,
        ]) {
          await open(tester, view);
          expect(tester.takeException(), isNull, reason: view);
        }
        await open(tester, l10n.tasksViewPlanner);
        await tester.ensureVisible(find.text(l10n.todayPickBig));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.todayPickBig));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
