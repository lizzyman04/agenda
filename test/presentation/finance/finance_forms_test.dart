import 'dart:async';

import 'package:agenda/application/finance/debt/debt_cubit.dart';
import 'package:agenda/application/finance/debt/debt_state.dart';
import 'package:agenda/application/finance/goal/goal_cubit.dart';
import 'package:agenda/application/finance/goal/goal_state.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_state.dart';
import 'package:agenda/application/finance/transaction/transaction_cubit.dart';
import 'package:agenda/application/finance/transaction/transaction_state.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/goals/screens/goal_form_screen.dart';
import 'package:agenda/presentation/finance/goals/widgets/add_contribution_sheet.dart';
import 'package:agenda/presentation/finance/screens/debt_form_screen.dart';
import 'package:agenda/presentation/finance/screens/recurring_payment_form_screen.dart';
import 'package:agenda/presentation/finance/screens/transaction_form_screen.dart';
import 'package:agenda/presentation/finance/widgets/budget/budget_limit_sheet.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/fake_wallets.dart';
import '../../support/app_fonts.dart';
import '../../support/screen_check.dart';

class _Tx extends MockCubit<TransactionState> implements TransactionCubit {}

class _Debts extends MockCubit<DebtState> implements DebtCubit {}

class _Payments extends MockCubit<RecurringPaymentState>
    implements RecurringPaymentCubit {}

class _Goal extends MockCubit<GoalState> implements GoalCubit {}

class _Categories extends Mock implements TransactionCategoryRepository {}

class _Goals extends Mock implements GoalRepository {}

class _AnyTx extends Fake implements Transaction {}

class _AnyDebt extends Fake implements Debt {}

class _AnyPayment extends Fake implements RecurringPayment {}

class _AnyGoal extends Fake implements SavingsGoal {}

final _now = DateTime(2026, 12, 26);

TransactionCategory _category(int id, String name, TransactionType type) =>
    TransactionCategory(
      id: id,
      namePtBr: name,
      type: type,
      isDefault: true,
      createdAt: _now,
    );

final _expenses = [
  for (final (i, name)
      in [
        'Alimentação',
        'Transporte',
        'Moradia',
        'Saúde',
        'Educação',
        'Lazer',
        'Roupas',
      ].indexed)
    _category(i + 1, name, TransactionType.expense),
];

final _goal = SavingsGoal(
  id: 5,
  title: 'Viagem',
  targetAmountCents: 2000000,
  contributions: const [],
  isCompleted: false,
  // Past, which the calendar must still open on.
  deadline: DateTime(2025, 3, 14),
  createdAt: _now,
  updatedAt: _now,
);

final _transaction = Transaction(
  id: 9,
  type: TransactionType.expense,
  amountCents: 125050,
  categoryId: 7,
  date: DateTime(2026, 3, 14),
  note: 'Camisa',
  linkedGoalId: 5,
  createdAt: _now,
  updatedAt: _now,
);

void main() {
  late _Tx tx;
  late _Debts debts;
  late _Payments payments;
  late _Goal goal;

  setUpAll(() async {
    await loadAppFonts();
    registerFallbackValue(_AnyTx());
    registerFallbackValue(_AnyDebt());
    registerFallbackValue(_AnyPayment());
    registerFallbackValue(_AnyGoal());
  });

  setUp(() {
    tx = _Tx();
    debts = _Debts();
    payments = _Payments();
    goal = _Goal();
    when(() => tx.createTransaction(any())).thenAnswer((_) async => true);
    when(() => tx.updateTransaction(any())).thenAnswer((_) async => true);
    when(() => debts.createDebt(any())).thenAnswer((_) async => true);
    when(() => payments.createPayment(any())).thenAnswer((_) async => true);
    when(() => goal.createGoal(any())).thenAnswer((_) async => true);
    when(() => goal.updateGoal(any())).thenAnswer((_) async => true);
    final categories = _Categories();
    when(categories.getAll).thenAnswer(
      (_) async => Success([
        ..._expenses,
        _category(20, 'Salário', TransactionType.income),
      ]),
    );
    when(
      () => categories.getByType(TransactionType.expense),
    ).thenAnswer((_) async => Success(_expenses));
    final goals = _Goals();
    when(goals.getActiveGoals).thenAnswer((_) async => Success([_goal]));
    getIt
      ..registerSingleton<TransactionCategoryRepository>(categories)
      ..registerSingleton<GoalRepository>(goals)
      ..registerFactory<GoalCubit>(() => goal);
  });

  tearDown(getIt.reset);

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
        key: UniqueKey(),
        providers: [
          walletsProvider(),
          BlocProvider<TransactionCubit>.value(value: tx),
          BlocProvider<DebtCubit>.value(value: debts),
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
          home: const Scaffold(body: Text('list')),
        ),
      ),
    );
    final context = tester.element(find.text('list'));
    unawaited(
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page)),
    );
    await tester.pumpAndSettle();
    return AppLocalizations.of(context);
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('a transaction is typed on the number pad and saved', (
    tester,
  ) async {
    final l10n = await pump(tester, const TransactionFormScreen());

    // Nothing is saved until the amount and the category are there.
    await tap(tester, find.text(l10n.saveTransaction));
    expect(find.text(l10n.errorAmountRequired), findsOneWidget);
    expect(find.text(l10n.errorCategoryRequired), findsOneWidget);

    for (final key in ['1', '2', '5', '0', ',', '5']) {
      await tester.tap(find.widgetWithText(InkWell, key));
      await tester.pump();
    }
    expect(find.text('1.250,5'), findsOneWidget);
    await tap(tester, find.text('Transporte'));
    expect(find.text(l10n.errorAmountRequired), findsNothing);
    await tap(tester, find.text(l10n.dayYesterday));
    await tap(tester, find.text('Viagem'));
    await tap(tester, find.text(l10n.saveTransaction));

    final saved =
        verify(() => tx.createTransaction(captureAny())).captured.single
            as Transaction;
    expect(saved.amountCents, 125050);
    expect(saved.type, TransactionType.expense);
    expect(saved.categoryId, 2);
    expect(saved.linkedGoalId, 5);
    final now = DateTime.now();
    expect(saved.date, DateTime(now.year, now.month, now.day - 1));
    expect(find.byType(TransactionFormScreen), findsNothing);
  });

  testWidgets('editing keeps what is not touched and can clear the rest', (
    tester,
  ) async {
    final l10n = await pump(
      tester,
      TransactionFormScreen(transaction: _transaction),
    );
    expect(find.text(l10n.editTransaction), findsOneWidget);
    expect(find.text('1.250,50'), findsOneWidget);
    // The last category of the strip was scrolled into view.
    expect(find.text('Roupas').hitTestable(), findsOneWidget);
    expect(find.text(l10n.income).hitTestable(), findsOneWidget);
    await tester.enterText(find.byType(TextField), '');
    await tap(tester, find.text(l10n.noLink));
    await tap(tester, find.text(l10n.saveTransaction));
    final saved =
        verify(() => tx.updateTransaction(captureAny())).captured.single
            as Transaction;
    expect(saved.note, isNull);
    expect(saved.linkedGoalId, isNull);
    expect(saved.categoryId, 7);
    expect(saved.date, _transaction.date);
  });

  testWidgets('a form stays open, as typed, when saving fails', (tester) async {
    when(() => debts.createDebt(any())).thenAnswer((_) async => false);
    final l10n = await pump(tester, const DebtFormScreen());
    await tap(tester, find.text(l10n.saveDebt));
    expect(find.text(l10n.errorTitleRequired), findsOneWidget);
    expect(find.text(l10n.errorCounterpartyRequired), findsOneWidget);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Empréstimo');
    await tester.enterText(fields.at(1), '1.250');
    await tester.enterText(fields.at(2), 'Marta');
    await tap(tester, find.text(l10n.toReceive));
    await tap(tester, find.text(l10n.inDays(7)));
    await tap(tester, find.text(l10n.saveDebt));
    expect(find.text(l10n.errorSaveFailed), findsOneWidget);
    expect(find.text('Empréstimo'), findsOneWidget);

    when(() => debts.createDebt(any())).thenAnswer((_) async => true);
    await tap(tester, find.text(l10n.saveDebt));
    expect(find.byType(DebtFormScreen), findsNothing);
    final saved =
        verify(() => debts.createDebt(captureAny())).captured.last as Debt;
    expect(saved.amountCents, 125000);
    expect(saved.counterparty, 'Marta');
  });

  testWidgets('a recurring payment takes a category and a cycle', (
    tester,
  ) async {
    final l10n = await pump(tester, const RecurringPaymentFormScreen());
    await tester.enterText(find.byType(TextField).at(0), 'Internet');
    await tester.enterText(find.byType(TextField).at(1), '2500');
    await tap(tester, find.text('Moradia'));
    await tap(tester, find.text(l10n.cycleYearly));
    await tap(tester, find.text(l10n.saveRecurringPayment));
    final saved =
        verify(() => payments.createPayment(captureAny())).captured.single
            as RecurringPayment;
    expect(saved.categoryId, 3);
    expect(saved.cycle, RecurringCycle.yearly);
    expect(saved.amountCents, 250000);
  });

  testWidgets('a goal can lose its date, and a past date opens the calendar', (
    tester,
  ) async {
    final l10n = await pump(tester, GoalFormScreen(goal: _goal));
    await tap(tester, find.textContaining('2025'));
    expect(tester.takeException(), isNull);
    expect(find.byType(DatePickerDialog), findsOneWidget);
    Navigator.of(tester.element(find.byType(DatePickerDialog))).pop();
    await tester.pumpAndSettle();
    await tap(tester, find.text(l10n.noDueDate));
    await tap(tester, find.text(l10n.saveGoal));
    final saved =
        verify(() => goal.updateGoal(captureAny())).captured.single
            as SavingsGoal;
    expect(saved.deadline, isNull);
  });

  final pages = <Widget>[
    const TransactionFormScreen(),
    TransactionFormScreen(transaction: _transaction),
    const DebtFormScreen(),
    const RecurringPaymentFormScreen(),
    GoalFormScreen(goal: _goal),
    const Scaffold(body: AddContributionSheet()),
    const Scaffold(
      body: BudgetLimitSheet(categoryName: 'Lazer', existingLimitCents: 0),
    ),
  ];

  testWidgets('every form can be tapped and read aloud', (tester) async {
    for (final page in pages) {
      await pump(tester, page);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    }
  });

  for (final (name, theme) in [
    ('light', AgendaTheme.light),
    ('dark', AgendaTheme.dark),
  ]) {
    testWidgets('every form can be read and tapped: $name', (tester) async {
      final problems = <String>[];
      for (final (i, page) in pages.indexed) {
        await pump(tester, page, size: const Size(400, 2400), theme: theme);
        problems.addAll(await screenProblems(tester, '${page.runtimeType} $i'));
      }
      expect(problems, isEmpty, reason: problems.join('\n'));
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('320 px and 200% text do not overflow: $name $locale', (
        tester,
      ) async {
        for (final page in pages) {
          await pump(
            tester,
            page,
            size: const Size(320, 568),
            text: 2,
            locale: locale,
            theme: theme,
          );
          expect(tester.takeException(), isNull);
        }
      });
    }
  }
}
