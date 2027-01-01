import 'package:agenda/application/finance/budget/budget_cubit.dart';
import 'package:agenda/application/finance/budget/budget_state.dart';
import 'package:agenda/application/finance/wallet/money_mover.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/domain/finance/wallet/wallet_repository.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/wallets/screens/wallet_list_screen.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/fake_wallets.dart';

class _Transactions extends Mock implements TransactionRepository {}

class _Wallets extends Mock implements WalletRepository {}

class _Categories extends Mock implements TransactionCategoryRepository {}

class _Goals extends Mock implements GoalRepository {}

class _Budget extends MockCubit<BudgetState> implements BudgetCubit {}

const _income = TransactionType.income;
const _expense = TransactionType.expense;

TransactionCategory _category(int id, String name, TransactionType type) =>
    TransactionCategory(
      id: id,
      namePtBr: name,
      nameEn: name == 'Outros' ? 'Other' : name,
      type: type,
      isDefault: true,
      createdAt: DateTime(2026),
    );

final _categories = [
  _category(1, 'Lazer', _expense),
  _category(2, 'Comida', _expense),
  _category(3, 'Outros', _expense),
  _category(4, 'Salário', _income),
  _category(5, 'Outros', _income),
];

void main() {
  late _Transactions transactions;
  late List<Transaction> saved;
  late List<int> deleted;

  setUpAll(() {
    registerFallbackValue(
      Transaction(
        id: 0,
        type: _expense,
        amountCents: 1,
        categoryId: 1,
        date: DateTime(2026),
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
    );
    registerFallbackValue(_expense);
  });

  setUp(() {
    saved = [];
    deleted = [];
    transactions = _Transactions();
    when(() => transactions.createTransaction(any())).thenAnswer((call) async {
      final asked = call.positionalArguments.first as Transaction;
      saved.add(asked);
      return Success(
        Transaction(
          id: saved.length,
          type: asked.type,
          amountCents: asked.amountCents,
          categoryId: asked.categoryId,
          date: asked.date,
          createdAt: asked.createdAt,
          updatedAt: asked.updatedAt,
        ),
      );
    });
    when(() => transactions.softDelete(any())).thenAnswer((call) async {
      deleted.add(call.positionalArguments.first as int);
      return Success(saved.first);
    });
    final categories = _Categories();
    when(categories.getAll).thenAnswer((_) async => Success(_categories));
    when(() => categories.getByType(any())).thenAnswer((call) async {
      final type = call.positionalArguments.first;
      return Success(_categories.where((c) => c.type == type).toList());
    });
    final goals = _Goals();
    when(goals.getActiveGoals).thenAnswer(
      (_) async => Success([
        SavingsGoal(
          id: 7,
          title: 'Viagem',
          targetAmountCents: 1000000,
          contributions: const [],
          isCompleted: false,
          createdAt: DateTime(2026),
          updatedAt: DateTime(2026),
        ),
      ]),
    );
    getIt
      ..registerSingleton<TransactionCategoryRepository>(categories)
      ..registerSingleton<GoalRepository>(goals)
      ..registerSingleton(MoneyMover(transactions, _Wallets()));
  });

  tearDown(getIt.reset);

  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> open(WidgetTester tester, String operation) async {
    tester.view
      ..physicalSize = const Size(400, 1000)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final budget = _Budget();
    when(budget.reload).thenAnswer((_) async {});
    when(() => budget.state).thenReturn(
      const BudgetLoaded(
        budgets: {2: (limitCents: 100000, spentCents: 40000)},
        categories: [],
      ),
    );
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          walletsProvider(twoWallets),
          BlocProvider<BudgetCubit>.value(value: budget),
        ],
        child: MaterialApp(
          locale: const Locale('pt'),
          theme: AgendaTheme.light,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: WalletListScreen()),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('M-Pesa'));
    await settle(tester);
    if (operation != 'Depositar') {
      await tester.tap(find.text(operation).last);
      await settle(tester);
    }
  }

  Future<void> submit(WidgetTester tester, String action) async {
    final button = find.widgetWithText(FilledButton, action).last;
    await tester.ensureVisible(button);
    await tester.tap(button);
    await settle(tester);
  }

  testWidgets('a deposit only needs the amount', (tester) async {
    await open(tester, 'Depositar');
    await submit(tester, 'Depositar');
    expect(saved, isEmpty);
    await tester.enterText(find.byType(TextField).first, '500');
    await submit(tester, 'Depositar');
    expect(saved.single.type, _income);
    expect(saved.single.amountCents, 50000);
    expect(saved.single.walletId, 2);
    expect(saved.single.categoryId, 5);
    expect(saved.single.note, isNull);
    expect(find.text('Depósito registrado'), findsOneWidget);
  });

  testWidgets('a withdrawal shows what its budget is left with', (
    tester,
  ) async {
    await open(tester, 'Levantar');
    expect(find.textContaining('Orçamento:'), findsNothing);
    await tester.enterText(find.byType(TextField).first, '100');
    await tester.enterText(find.byType(TextField).last, 'Almoço');
    await tester.tap(find.text('Comida'));
    await tester.pump();
    expect(find.textContaining('restam'), findsOneWidget);
    expect(find.textContaining('500,00'), findsWidgets);
    await tester.enterText(find.byType(TextField).first, '700');
    await tester.pump();
    expect(find.textContaining('acima do limite'), findsOneWidget);
    await submit(tester, 'Levantar');
    expect(saved.single.type, _expense);
    expect(saved.single.categoryId, 2);
    expect(saved.single.note, 'Almoço');
    expect(saved.single.linkedGoalId, isNull);
  });

  testWidgets('a withdrawal for a goal is saved, not spent', (tester) async {
    await open(tester, 'Levantar');
    await tester.enterText(find.byType(TextField).first, '100');
    await tester.tap(find.text('Viagem'));
    await tester.pump();
    expect(find.text('Comida'), findsNothing);
    await submit(tester, 'Levantar');
    expect(saved.single.linkedGoalId, 7);
    expect(saved.single.isSpending, isFalse);
  });

  testWidgets('a deposit for a goal is income and then saved', (tester) async {
    await open(tester, 'Depositar');
    await tester.enterText(find.byType(TextField).first, '100');
    await tester.tap(find.text('Viagem'));
    await tester.pump();
    await submit(tester, 'Depositar');
    expect(saved.map((t) => t.type), [_income, _expense]);
    expect(saved.map((t) => t.linkedGoalId), [null, 7]);
    await tester.tap(find.text('Desfazer'));
    await settle(tester);
    expect(deleted, [2, 1]);
  });

  testWidgets('a transfer is one tap away', (tester) async {
    await open(tester, 'Transferir');
    expect(find.text('Taxa de transferência (MT)'), findsOneWidget);
  });
}
