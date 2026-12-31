import 'package:agenda/application/finance/budget/budget_cubit.dart';
import 'package:agenda/application/finance/budget/budget_state.dart';
import 'package:agenda/application/finance/debt/debt_cubit.dart';
import 'package:agenda/application/finance/debt/debt_state.dart';
import 'package:agenda/application/finance/goal/goal_list_cubit.dart';
import 'package:agenda/application/finance/goal/goal_list_state.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_state.dart';
import 'package:agenda/application/finance/transaction/transaction_cubit.dart';
import 'package:agenda/application/finance/transaction/transaction_state.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_direction.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/goal/savings_goal_contribution.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/goals/widgets/goal_detail_body.dart';
import 'package:agenda/presentation/finance/screens/finance_section_screen.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/fake_wallets.dart';
import '../../support/app_fonts.dart';
import '../../support/screen_check.dart';

class _Tx extends MockCubit<TransactionState> implements TransactionCubit {}

class _Budgets extends MockCubit<BudgetState> implements BudgetCubit {}

class _Goals extends MockCubit<GoalListState> implements GoalListCubit {}

class _Debts extends MockCubit<DebtState> implements DebtCubit {}

class _Payments extends MockCubit<RecurringPaymentState>
    implements RecurringPaymentCubit {}

final _now = DateTime.now();
DateTime _day(int offset) => DateTime(_now.year, _now.month, _now.day + offset);

TransactionCategory _category(int id, String pt, String en) =>
    TransactionCategory(
      id: id,
      namePtBr: pt,
      nameEn: en,
      type: TransactionType.expense,
      isDefault: true,
      createdAt: _now,
    );

Transaction _tx(int id, int cents, int day, {String? note, bool out = true}) =>
    Transaction(
      id: id,
      type: out ? TransactionType.expense : TransactionType.income,
      amountCents: cents,
      categoryId: id.isEven ? 1 : 2,
      date: _day(day),
      note: note,
      createdAt: _now,
      updatedAt: _now,
    );

Debt _debt(int id, String title, DebtDirection way, {bool paid = false}) =>
    Debt(
      id: id,
      title: title,
      amountCents: id * 100000,
      direction: way,
      counterparty: 'Marta',
      dueDate: _day(12),
      isPaid: paid,
      createdAt: _now,
      updatedAt: _now,
    );

final _goal = SavingsGoal(
  id: 3,
  title: 'Viagem a Inhambane',
  targetAmountCents: 2000000,
  contributions: [
    SavingsGoalContribution(amountCents: 500000, date: _day(-3), note: 'Bónus'),
  ],
  isCompleted: false,
  deadline: _day(90),
  createdAt: _now,
  updatedAt: _now,
);

void main() {
  setUpAll(loadAppFonts);

  final categories = [
    _category(1, 'Alimentação', 'Food'),
    _category(2, 'Transporte', 'Transport'),
    _category(3, 'Saúde', 'Health'),
  ];
  late _Tx tx;
  late _Budgets budgets;
  late _Goals goals;
  late _Debts debts;
  late _Payments payments;

  setUp(() {
    tx = _Tx();
    budgets = _Budgets();
    goals = _Goals();
    debts = _Debts();
    payments = _Payments();
    when(tx.start).thenAnswer((_) async {});
    when(budgets.start).thenAnswer((_) async {});
    when(goals.start).thenAnswer((_) async {});
    when(debts.start).thenAnswer((_) async {});
    when(payments.start).thenAnswer((_) async {});
    when(() => debts.togglePaid(any())).thenAnswer((_) async {});
    when(() => tx.state).thenReturn(
      TransactionLoaded(
        transactions: [
          _tx(1, 45000, 0, note: 'Chapa'),
          _tx(2, 125050, 0),
          _tx(3, 3500000, -1, note: 'Salário', out: false),
          _tx(4, 80000, -400),
        ],
        categories: categories,
      ),
    );
    when(() => budgets.state).thenReturn(
      BudgetLoaded(
        budgets: const {
          1: (limitCents: 1000000, spentCents: 850000),
          2: (limitCents: 300000, spentCents: 330000),
          3: (limitCents: 0, spentCents: 20000),
        },
        categories: categories,
      ),
    );
    when(() => goals.state).thenReturn(
      GoalListLoaded(goals: [_goal], taggedCents: const {3: 500000}),
    );
    when(() => debts.state).thenReturn(
      DebtLoaded(
        debts: [
          _debt(1, 'Empréstimo', DebtDirection.toPay),
          _debt(2, 'Projeto', DebtDirection.toReceive),
          _debt(4, 'Renda', DebtDirection.toPay, paid: true),
        ],
      ),
    );
    when(() => payments.state).thenReturn(
      RecurringPaymentLoaded(
        payments: [
          for (final (id, title) in [(1, 'Internet'), (2, 'Ginásio')])
            RecurringPayment(
              id: id,
              title: title,
              amountCents: 250000,
              categoryId: 1,
              cycle: RecurringCycle.monthly,
              nextDueDate: _day(5),
              isActive: id == 1,
              createdAt: _now,
              updatedAt: _now,
            ),
        ],
      ),
    );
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
        key: UniqueKey(),
        providers: [
          walletsProvider(),
          BlocProvider<TransactionCubit>.value(value: tx),
          BlocProvider<BudgetCubit>.value(value: budgets),
          BlocProvider<GoalListCubit>.value(value: goals),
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
          home: page,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return AppLocalizations.of(tester.element(find.byType(Scaffold).first));
  }

  Widget detail() => Scaffold(
    body: GoalDetailBody(goal: _goal, taggedTransactionsCents: 500000),
  );

  testWidgets('transactions are grouped by day and filtered by type', (
    tester,
  ) async {
    final l10n = await pump(
      tester,
      const FinanceSectionScreen(FinanceSection.transactions),
    );
    expect(find.text(l10n.navToday), findsOneWidget);
    expect(find.text(l10n.dayYesterday), findsOneWidget);
    expect(find.textContaining('${_day(-400).year}'), findsOneWidget);

    await tester.tap(find.text(l10n.transactionsIncome));
    await tester.pumpAndSettle();
    expect(find.text('Salário'), findsOneWidget);
    expect(find.text('Chapa'), findsNothing);
  });

  testWidgets('debts add up what is open, and the check pays one', (
    tester,
  ) async {
    final l10n = await pump(
      tester,
      const FinanceSectionScreen(FinanceSection.debts),
    );
    // The paid one is listed apart and not added.
    expect(find.text(l10n.debtsPaid), findsOneWidget);
    expect(find.textContaining('1.000,00'), findsNWidgets(2));
    await tester.tap(
      find.bySemanticsLabel(l10n.debtMarkPaid('Empréstimo')),
    );
    verify(() => debts.togglePaid(1)).called(1);
  });

  testWidgets('budgets show the percentage and what has no limit', (
    tester,
  ) async {
    final l10n = await pump(
      tester,
      const FinanceSectionScreen(FinanceSection.budgets),
    );
    expect(find.text('85%'), findsOneWidget);
    expect(find.text('110%'), findsOneWidget);
    expect(find.text(l10n.setBudgetLimit), findsOneWidget);
    expect(find.textContaining('12.000,00'), findsOneWidget);
  });

  testWidgets('a goal counts linked transactions in the list and its page', (
    tester,
  ) async {
    await pump(tester, const FinanceSectionScreen(FinanceSection.goals));
    expect(find.text('50%'), findsOneWidget);
    await pump(tester, detail());
    expect(find.text('50%'), findsOneWidget);
  });

  testWidgets('every list can be tapped and read aloud', (tester) async {
    for (final section in FinanceSection.values) {
      await pump(tester, FinanceSectionScreen(section));
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    }
  });

  for (final (name, theme) in [
    ('light', AgendaTheme.light),
    ('dark', AgendaTheme.dark),
  ]) {
    testWidgets('every list can be read and tapped: $name', (tester) async {
      final problems = <String>[];
      for (final (i, page) in [
        for (final section in FinanceSection.values)
          FinanceSectionScreen(section),
        detail(),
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
          for (final section in FinanceSection.values)
            FinanceSectionScreen(section),
          detail(),
        ]) {
          await pump(
            tester,
            page,
            size: const Size(320, 568),
            text: 2,
            locale: locale,
            theme: theme,
          );
          await tester.drag(find.byType(ListView), const Offset(0, -3000));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      });
    }
  }
}
