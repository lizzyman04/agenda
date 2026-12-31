import 'package:agenda/application/finance/dashboard/home_dashboard_cubit.dart';
import 'package:agenda/application/finance/dashboard/home_dashboard_state.dart';
import 'package:agenda/application/finance/goal/goal_list_cubit.dart';
import 'package:agenda/application/finance/goal/goal_list_state.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_state.dart';
import 'package:agenda/application/notifications/reminder_access_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/application/tasks/today/today_cubit.dart';
import 'package:agenda/application/tasks/today/today_state.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/core/failures/failure.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:agenda/domain/tasks/today_plan.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shell/shell_nav_bar.dart';
import 'package:agenda/presentation/shell/shell_navigation.dart';
import 'package:agenda/presentation/tasks/screens/task_detail_screen.dart';
import 'package:agenda/presentation/tasks/widgets/task_check.dart';
import 'package:agenda/presentation/today/screens/today_screen.dart';
import 'package:agenda/presentation/today/widgets/due_card.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/fake_wallets.dart';
import '../../support/app_fonts.dart';
import '../../support/screen_check.dart';

class _Today extends MockCubit<TodayState> implements TodayCubit {}

class _Tasks extends MockCubit<TaskListState> implements TaskListCubit {}

class _Money extends MockCubit<HomeDashboardState>
    implements HomeDashboardCubit {}

class _Payments extends MockCubit<RecurringPaymentState>
    implements RecurringPaymentCubit {}

class _Goals extends MockCubit<GoalListState> implements GoalListCubit {}

class _Access extends MockCubit<ReminderAccess>
    implements ReminderAccessCubit {}

final _day = DateTime(2026, 3, 10, 9);

Item _item(
  int id,
  String title,
  SizeCategory size, {
  int? time,
  bool done = false,
  String? rule,
}) => Item(
  id: id,
  type: ItemType.task,
  title: title,
  sizeCategory: size,
  dueDate: DateTime(2026, 3, 10),
  dueTimeMinutes: time,
  isCompleted: done,
  completedAt: done ? _day : null,
  recurrenceRule: rule,
  createdAt: _day,
  updatedAt: _day,
);

final _full = [
  _item(1, 'Fechar proposta do cliente', SizeCategory.big, time: 870),
  _item(2, 'Rever contrato do escritório', SizeCategory.medium, time: 600),
  _item(3, 'Preparar aula de quinta', SizeCategory.medium),
  _item(4, 'Ligar ao contabilista', SizeCategory.medium, time: 1020),
  _item(5, 'Comprar pão', SizeCategory.small),
  _item(6, 'Responder à Marta', SizeCategory.small),
  _item(7, 'Pagar internet', SizeCategory.small),
  _item(8, 'Marcar dentista', SizeCategory.small),
  _item(9, 'Regar plantas', SizeCategory.small, done: true),
];

RecurringPayment _payment(
  int id,
  String title,
  DateTime due, {
  bool income = false,
  DateTime? askAgainAt,
}) =>
    RecurringPayment(
      isIncome: income,
      askAgainAt: askAgainAt,
      id: id,
      title: title,
      categoryId: 1,
      cycle: RecurringCycle.monthly,
      amountCents: 250000,
      isActive: true,
      nextDueDate: due,
      createdAt: _day,
      updatedAt: _day,
    );

void main() {
  setUpAll(() async {
    registerFallbackValue(_full.first);
    await loadAppFonts();
  });

  late _Today today;
  late _Tasks tasks;
  late _Money money;
  late _Payments payments;
  late _Access access;
  late _Goals goals;

  setUp(() {
    appTab.value = AppTab.today;
    today = _Today();
    tasks = _Tasks();
    money = _Money();
    payments = _Payments();
    access = _Access();
    goals = _Goals();
    when(() => goals.start()).thenAnswer((_) async {});
    when(() => goals.state).thenReturn(const GoalListLoaded(goals: []));
    when(() => access.state).thenReturn(ReminderAccess.ok);
    when(() => access.refresh()).thenAnswer((_) async {});
    when(() => today.start()).thenAnswer((_) async {});
    when(() => today.reload()).thenAnswer((_) async {});
    when(() => today.candidates()).thenAnswer((_) async => const []);
    when(() => money.start()).thenAnswer((_) async {});
    when(() => payments.start()).thenAnswer((_) async {});
    when(() => tasks.completeItem(any())).thenAnswer((_) async {});
    when(() => tasks.updateItem(any())).thenAnswer((_) async => true);
    when(() => tasks.state).thenReturn(const TaskListLoaded(items: []));
    when(() => money.state).thenReturn(
      HomeDashboardLoaded(
        balanceCents: 4825050,
        netWorthCents: 6000000,
        selectedMonth: DateTime(2026, 3),
        categorySpend: const {},
        categories: const [],
      ),
    );
    when(() => payments.state).thenReturn(
      RecurringPaymentLoaded(payments: [
        _payment(1, 'Internet', DateTime(2026, 3, 10)),
        _payment(2, 'Renda', DateTime(2026, 3, 20)),
        _payment(3, 'Aluguel', DateTime(2026, 3, 8), income: true),
      ]),
    );
  });

  void show(List<Item> items) => when(() => today.state).thenReturn(
    TodayLoaded(day: _day, plan: TodayPlan.of(items, day: _day)),
  );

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
          walletsProvider(),
          BlocProvider<TodayCubit>.value(value: today),
          BlocProvider<ReminderAccessCubit>.value(value: access),
          BlocProvider<TaskListCubit>.value(value: tasks),
          BlocProvider<GoalListCubit>.value(value: goals),
          BlocProvider<HomeDashboardCubit>.value(value: money),
          BlocProvider<RecurringPaymentCubit>.value(value: payments),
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
          home: Scaffold(
            body: const TodayScreen(),
            bottomNavigationBar: ShellNavBar(
              selected: AppTab.today,
              onSelected: (_) {},
              onAdd: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return AppLocalizations.of(tester.element(find.byType(TodayScreen)));
  }

  testWidgets('a full day fits 375 x 780 without scrolling', (tester) async {
    // Put off until later, the payment is only a reminder on the strip.
    when(() => payments.state).thenReturn(
      RecurringPaymentLoaded(payments: [
        _payment(
          1,
          'Internet',
          DateTime(2026, 3, 10),
          askAgainAt: DateTime(2026, 3, 10, 13),
        ),
      ]),
    );
    show(_full);
    final l10n = await pump(tester);

    expect(find.text(l10n.todayLeft(8, 9)), findsOneWidget);
    expect(find.text('14:30'), findsOneWidget);
    expect(find.text(l10n.todayPaymentDue('Internet')), findsOneWidget);
    expect(
      tester.getTopRight(find.text(l10n.todayPaymentDue('Internet'))).dx,
      greaterThan(330),
      reason: 'the payment sits at the right edge',
    );
    final list = tester.state<ScrollableState>(find.byType(Scrollable).first);
    expect(list.position.maxScrollExtent, 0);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  for (final (name, theme) in [
    ('light', AgendaTheme.light),
    ('dark', AgendaTheme.dark),
  ]) {
    testWidgets('Hoje can be read and tapped: $name', (tester) async {
      show(_full);
      await pump(tester, size: const Size(400, 1600), theme: theme);
      final problems = await screenProblems(tester, 'Hoje');
      show(const []);
      await pump(tester, size: const Size(400, 1600), theme: theme);
      problems.addAll(await screenProblems(tester, 'Hoje, empty'));
      expect(problems, isEmpty, reason: problems.join('\n'));
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('320 px and 200% text do not overflow: $name $locale', (
        tester,
      ) async {
        show(_full);
        await pump(
          tester,
          size: const Size(320, 568),
          text: 2,
          locale: locale,
          theme: theme,
        );
        await tester.drag(find.byType(ListView), const Offset(0, -3000));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('what is due is asked about: yes, another amount, not yet', (
    tester,
  ) async {
    when(() => payments.state).thenReturn(
      RecurringPaymentLoaded(payments: [
        _payment(1, 'Internet', DateTime(2026, 3, 10)),
        _payment(2, 'Aluguel', DateTime(2026, 3, 8), income: true),
        _payment(3, 'Renda', DateTime(2026, 3, 20)),
      ]),
    );
    show(const []);
    final l10n = await pump(tester, size: const Size(400, 1600));

    expect(find.byType(DueCard), findsNWidgets(2));
    expect(find.text('Internet · ${l10n.dueBillToday}'), findsOneWidget);
    expect(find.text('Aluguel · ${l10n.paymentDaysLate(2)}'), findsOneWidget);
    expect(find.text(l10n.paymentIPaid), findsOneWidget);
    expect(find.text(l10n.paymentIReceived), findsOneWidget);
    expect(find.text(l10n.dueNotYet), findsNWidgets(2));
    expect(find.text(l10n.dueOtherAmount), findsNWidgets(2));
  });

  testWidgets('an empty day offers the three sizes', (tester) async {
    show([]);
    final l10n = await pump(tester);

    expect(find.text(l10n.todayEmptyTitle), findsOneWidget);
    expect(find.text(l10n.todayPickBig), findsOneWidget);
    expect(find.text(l10n.todayPickMedium), findsNWidgets(3));
    expect(find.text(l10n.todayAddSmall), findsOneWidget);
  });

  testWidgets('says so when everything is done', (tester) async {
    show([_full.last]);
    final l10n = await pump(tester);

    expect(find.text(l10n.todayDone), findsOneWidget);
  });

  testWidgets('the check completes a task and reopens a done one', (
    tester,
  ) async {
    show(_full);
    final l10n = await pump(tester, size: const Size(400, 1600));

    await tester.tap(
      find.bySemanticsLabel(l10n.todayComplete('Comprar pão')),
    );
    verify(() => tasks.completeItem(_full[4])).called(1);

    await tester.tap(find.bySemanticsLabel(l10n.todayReopen('Regar plantas')));
    final saved =
        verify(() => tasks.updateItem(captureAny())).captured.single as Item;
    expect(saved.isCompleted, isFalse);
    expect(saved.completedAt, isNull);
  });

  testWidgets('a done recurring task cannot be reopened', (tester) async {
    show([_item(1, 'Regar', SizeCategory.small, done: true, rule: 'DAILY')]);
    final l10n = await pump(tester);

    expect(find.bySemanticsLabel(l10n.todayReopen('Regar')), findsNothing);
    await tester.tap(find.byType(TaskCheck), warnIfMissed: false);
    verifyNever(() => tasks.updateItem(any()));
  });

  testWidgets('a task opens its detail; the balance opens Finanças', (
    tester,
  ) async {
    show(_full);
    final l10n = await pump(tester, size: const Size(400, 1600));

    await tester.tap(find.text(l10n.currentBalance));
    expect(appTab.value, AppTab.finance);

    await tester.tap(find.text('Preparar aula de quinta'));
    await tester.pumpAndSettle();
    expect(find.byType(TaskDetailScreen), findsOneWidget);
  });

  testWidgets('an overdue payment says so and counts the others', (
    tester,
  ) async {
    show([]);
    final later = DateTime(2026, 3, 10, 13);
    when(() => payments.state).thenReturn(
      RecurringPaymentLoaded(payments: [
        _payment(1, 'Internet', DateTime(2026, 3, 10), askAgainAt: later),
        _payment(2, 'Renda', DateTime(2026, 3, 5), askAgainAt: later),
      ]),
    );
    final l10n = await pump(tester);

    expect(
      find.text(
        '${l10n.todayPaymentLate('Renda')} ${l10n.todayPaymentsMore(1)}',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a failed read shows a message, not an empty day', (
    tester,
  ) async {
    when(
      () => today.state,
    ).thenReturn(const TodayError(DatabaseFailure('broken')));
    final l10n = await pump(tester);

    expect(find.text(l10n.errorLoadFailed), findsOneWidget);
    expect(find.text(l10n.todayEmptyTitle), findsNothing);
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets('a close goal shows the way to it at $scale', (tester) async {
      when(() => goals.state).thenReturn(
        GoalListLoaded(
          goals: [
            SavingsGoal(
              id: 1,
              title: 'Reserva',
              targetAmountCents: 1000000,
              contributions: const [],
              isCompleted: false,
              deadline: DateTime(2026, 3, 20),
              createdAt: _day,
              updatedAt: _day,
            ),
          ],
        ),
      );
      show(const []);
      await pump(tester, size: const Size(320, 2400), text: scale);
      expect(find.text('Reserva'), findsOneWidget);
      expect(find.text('Faltam 10 dias'), findsOneWidget);
      // 2.500 in, two bills of 2.500 out: nothing is left for the goal.
      expect(find.textContaining('1.000,00'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
