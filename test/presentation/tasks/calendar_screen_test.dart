import 'package:agenda/application/tasks/calendar/calendar_cubit.dart';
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
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/infrastructure/tasks/recurrence_engine_impl.dart';
import 'package:agenda/presentation/tasks/calendar/calendar_screen.dart';
import 'package:agenda/presentation/tasks/form/screens/task_form_screen.dart';
import 'package:agenda/presentation/tasks/screens/task_detail_screen.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/app_fonts.dart';
import '../../support/fake_projects.dart';
import '../../support/screen_check.dart';

class _Items extends Mock implements ItemRepository {}

class _Goals extends Mock implements GoalRepository {}

class _Debts extends Mock implements DebtRepository {}

class _Tasks extends MockCubit<TaskListState> implements TaskListCubit {}

final _now = DateTime(2026, 12, 30, 9, 20);

Item _item(
  int id,
  String title,
  int day, {
  int? time,
  String? rule,
  bool done = false,
}) => Item(
  id: id,
  type: ItemType.task,
  title: title,
  dueDate: DateTime(2026, 12, day),
  dueTimeMinutes: time,
  recurrenceRule: rule,
  isCompleted: done,
  createdAt: _now,
  updatedAt: _now,
);

final List<Item> _items = [
  _item(1, 'Comprar pão', 30),
  _item(2, 'Reunião com o cliente', 30, time: 480),
  _item(3, 'Fechar proposta', 30, time: 500),
  _item(4, 'Ligar ao contabilista', 30, time: 1140),
  _item(5, 'Treino', 30, time: 1110, rule: 'FREQ=DAILY'),
  _item(6, 'Pagar internet', 28, time: 600, done: true),
  _item(7, 'Rever contrato', 30, time: 660),
];

void main() {
  setUpAll(() async {
    registerFallbackValue(_now);
    await loadAppFonts();
  });

  late _Items items;

  setUp(() {
    final goals = _Goals();
    final debts = _Debts();
    when(goals.getActiveGoals).thenAnswer((_) async => const Success([]));
    when(debts.getDebts).thenAnswer((_) async => const Success([]));
    getIt
      ..registerSingleton<GoalRepository>(goals)
      ..registerSingleton<ItemRepository>(fakeProjects())
      ..registerSingleton<DebtRepository>(debts);
    addTearDown(getIt.reset);
    items = _Items();
    when(() => items.watchChanges()).thenAnswer((_) => const Stream.empty());
    when(
      () => items.getCalendarItems(
        from: any(named: 'from'),
        toExclusive: any(named: 'toExclusive'),
      ),
    ).thenAnswer((_) async => Success(_items));
  });

  Future<AppLocalizations> pump(
    WidgetTester tester, {
    Size size = const Size(400, 1700),
    double text = 1,
    Locale locale = const Locale('pt', 'BR'),
    ThemeData? theme,
    DateTime? now,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final tasks = _Tasks();
    when(() => tasks.state).thenReturn(TaskListLoaded(items: _items));
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<TaskListCubit>.value(value: tasks),
          BlocProvider(
            create:
                (_) => CalendarCubit(
                  items,
                  const RecurrenceEngineImpl(),
                  clock: () => now ?? _now,
                ),
          ),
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
          home: const CalendarScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return AppLocalizations.of(tester.element(find.byType(CalendarScreen)));
  }

  Future<void> open(WidgetTester tester, String view) async {
    await tester.ensureVisible(find.text(view));
    await tester.tap(find.text(view));
    await tester.pumpAndSettle();
  }

  TaskFormScreen form(WidgetTester tester) =>
      tester.widget(find.byType(TaskFormScreen));

  testWidgets('an empty hour adds a task there', (tester) async {
    final l10n = await pump(tester);
    await open(tester, l10n.calendarDay);
    await tester.tap(find.bySemanticsLabel(l10n.calendarAdd('15:00')));
    await tester.pumpAndSettle();
    expect(form(tester).draft!.dueDate, DateTime(2026, 12, 30));
    expect(form(tester).draft!.dueTimeMinutes, 900);
  });

  testWidgets('the day opens at this hour and the year at this month', (
    tester,
  ) async {
    const size = Size(400, 700);
    final l10n = await pump(
      tester,
      size: size,
      now: DateTime(2026, 12, 30, 21, 30),
    );
    final screen = Offset.zero & size;

    await tester.tap(find.text(l10n.calendarDay));
    await tester.pumpAndSettle();
    expect(screen.contains(tester.getCenter(find.text('21:00'))), isTrue);

    await tester.drag(find.text('21:00'), const Offset(0, 3000));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.calendarYear));
    await tester.pumpAndSettle();
    expect(screen.contains(tester.getCenter(find.text('Dezembro'))), isTrue);
    // The views stay within reach after the jump.
    expect(find.text(l10n.calendarDay).hitTestable(), findsOneWidget);
  });

  testWidgets('a task on the day opens', (tester) async {
    final l10n = await pump(tester);
    await open(tester, l10n.calendarDay);
    await tester.tap(find.text('08:00  Reunião com o cliente'));
    await tester.pumpAndSettle();
    expect(find.byType(TaskDetailScreen), findsOneWidget);
  });

  testWidgets('the early hours unfold', (tester) async {
    final l10n = await pump(tester);
    await open(tester, l10n.calendarDay);
    expect(find.text('05:00'), findsNothing);
    await tester.tap(find.text(l10n.calendarEarly));
    await tester.pumpAndSettle();
    expect(find.text('05:00'), findsOneWidget);
  });

  testWidgets('the week adds to an empty part and opens a full one', (
    tester,
  ) async {
    final l10n = await pump(tester);
    expect(find.text('+1'), findsOneWidget, reason: 'three in the morning');

    await tester.tap(
      find.bySemanticsLabel(
        l10n.calendarAdd('terça-feira, 29 de dezembro, Tarde'),
      ),
    );
    await tester.pumpAndSettle();
    expect(form(tester).draft!.dueDate, DateTime(2026, 12, 29));
    expect(form(tester).draft!.dueTimeMinutes, 14 * 60);
    Navigator.of(tester.element(find.byType(TaskFormScreen))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Fechar proposta'));
    await tester.pumpAndSettle();
    expect(find.text('08:20  Fechar proposta'), findsOneWidget);
  });

  testWidgets('from the year to a month to a day', (tester) async {
    final l10n = await pump(tester);
    await open(tester, l10n.calendarYear);
    // Seven tasks and one repeat, on the 31st.
    expect(find.text(l10n.calendarCount(8)), findsOneWidget);
    await tester.tap(find.text('Dezembro'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.bySemanticsLabel(
        'quinta-feira, 31 de dezembro, ${l10n.calendarCount(1)}',
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('18:30  Treino'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(l10n.calendarRepeats)), findsOneWidget);

    await tester.tap(find.text(l10n.navToday));
    await tester.pumpAndSettle();
    expect(find.text('08:00  Reunião com o cliente'), findsOneWidget);
    expect(find.text(l10n.navToday), findsNothing);
  });

  for (final (name, theme) in [
    ('light', AgendaTheme.light),
    ('dark', AgendaTheme.dark),
  ]) {
    testWidgets('every span can be read and tapped: $name', (tester) async {
      final l10n = await pump(tester, theme: theme);
      final problems = <String>[];
      for (final view in [
        l10n.calendarWeek,
        l10n.calendarDay,
        l10n.calendarMonth,
        l10n.calendarYear,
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
          l10n.calendarWeek,
          l10n.calendarDay,
          l10n.calendarMonth,
          l10n.calendarYear,
        ]) {
          await tester.drag(find.byType(ListView), const Offset(0, 3000));
          await tester.pumpAndSettle();
          await open(tester, view);
          await tester.drag(find.byType(ListView), const Offset(0, -900));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: view);
        }
      });
    }
  }
}
