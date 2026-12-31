import 'dart:async';

import 'package:agenda/application/finance/debt/debt_cubit.dart';
import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/application/finance/payment/payment_recorder.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_direction.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/payment/payment_record.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/screens/debt_detail_screen.dart';
import 'package:agenda/presentation/finance/payments/screens/recurring_detail_screen.dart';
import 'package:agenda/presentation/finance/payments/widgets/pay_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_wallets.dart';
import '../../support/app_fonts.dart';
import '../../support/screen_check.dart';

final _now = DateTime.now();
DateTime _day(int offset) => DateTime(_now.year, _now.month, _now.day + offset);

/// One debt, kept in memory.
class _Debts implements DebtRepository {
  Debt debt = Debt(
    id: 1,
    title: 'Empréstimo',
    amountCents: 100000,
    direction: DebtDirection.toPay,
    counterparty: 'Marta',
    dueDate: _day(-5),
    isPaid: false,
    payments: [
      PaymentRecord(amountCents: 30000, date: _day(-2), dueDate: _day(-5)),
      PaymentRecord(amountCents: 10000, date: _day(-6), dueDate: _day(-5)),
    ],
    createdAt: _now,
    updatedAt: _now,
  );

  @override
  AsyncResult<List<Debt>> getDebts() async => Success([debt]);
  @override
  AsyncResult<Debt> getDebt(int id) async => Success(debt);
  @override
  AsyncResult<Debt> updateDebt(Debt d) async {
    debt = d;
    _changes.add(null);
    return Success(d);
  }

  final _changes = StreamController<void>.broadcast();
  @override
  Stream<void> watchChanges() => _changes.stream;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Bills implements RecurringPaymentRepository {
  RecurringPayment bill = RecurringPayment(
    id: 1,
    title: 'Internet',
    amountCents: 250000,
    categoryId: 1,
    cycle: RecurringCycle.monthly,
    nextDueDate: DateTime(2027, 1, 10),
    isActive: true,
    createdAt: _now,
    updatedAt: _now,
  );

  @override
  AsyncResult<List<RecurringPayment>> getPayments() async => Success([bill]);
  @override
  AsyncResult<RecurringPayment> getPayment(int id) async => Success(bill);
  @override
  AsyncResult<RecurringPayment> updatePayment(RecurringPayment p) async =>
      Success(bill = p);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Transactions implements TransactionRepository {
  final List<Transaction> rows = [];

  @override
  AsyncResult<Transaction> createTransaction(Transaction t) async {
    rows.add(t.copyWith(id: rows.length + 1));
    return Success(rows.last);
  }

  @override
  AsyncResult<Transaction> softDelete(int id) async =>
      Success(rows.removeAt(rows.indexWhere((t) => t.id == id)));
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Categories implements TransactionCategoryRepository {
  @override
  AsyncResult<List<TransactionCategory>> getByType(
    TransactionType type,
  ) async => Success([
    for (final (id, pt, en) in [
      (1, 'Moradia', 'Housing'),
      (2, 'Outros', 'Other'),
    ])
      TransactionCategory(
        id: id,
        namePtBr: pt,
        nameEn: en,
        type: type,
        isDefault: true,
        createdAt: _now,
      ),
  ]);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  setUpAll(loadAppFonts);

  late _Debts debts;
  late _Bills bills;
  late _Transactions transactions;

  setUp(() async {
    await getIt.reset();
    debts = _Debts();
    bills = _Bills();
    transactions = _Transactions();
    getIt
      ..registerSingleton<TransactionCategoryRepository>(_Categories())
      ..registerSingleton(
        PaymentRecorder(debts, bills, PaymentLedger(transactions)),
      );
  });
  tearDown(getIt.reset);

  Future<AppLocalizations> pump(
    WidgetTester tester,
    Widget page, {
    Size size = const Size(400, 900),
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
          BlocProvider(
            create: (_) => DebtCubit(debts, transactions)..start().ignore(),
          ),
          BlocProvider(
            create: (_) => RecurringPaymentCubit(bills)..start().ignore(),
          ),
        ],
        child: MaterialApp(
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

  testWidgets('a debt shows what is left and how each payment went', (
    tester,
  ) async {
    await pump(tester, const DebtDetailScreen(debtId: 1));
    expect(find.textContaining('600,00'), findsOneWidget);
    expect(find.text('3 dias depois do prazo'), findsOneWidget);
    expect(find.text('No prazo'), findsOneWidget);
    // By date, whatever the order they were typed in.
    expect(
      tester.getTopLeft(find.text('3 dias depois do prazo')).dy,
      lessThan(tester.getTopLeft(find.text('No prazo')).dy),
    );
  });

  testWidgets('paying what is left settles the debt, and undo opens it', (
    tester,
  ) async {
    final l10n = await pump(tester, const DebtDetailScreen(debtId: 1));
    await tester.tap(find.text(l10n.paymentRecord));
    await tester.pumpAndSettle();
    expect(find.text('600,00'), findsOneWidget);
    await tester.tap(
      find.widgetWithText(FilledButton, l10n.paymentRecord).last,
    );
    await tester.pumpAndSettle();

    expect(debts.debt.isPaid, isTrue);
    expect(transactions.rows.single.amountCents, 60000);
    expect(transactions.rows.single.categoryId, 2);
    expect(find.text(l10n.paymentRecord), findsNothing);

    await tester.tap(find.text(l10n.undo));
    await tester.pumpAndSettle();
    expect(debts.debt.isPaid, isFalse);
    expect(transactions.rows, isEmpty);
    expect(find.text(l10n.paymentRecord), findsOneWidget);
  });

  testWidgets('"Paguei" moves the bill to its next date', (tester) async {
    final l10n = await pump(tester, const RecurringDetailScreen(paymentId: 1));
    await tester.tap(find.text('Paguei'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.paymentAddExpense));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.paymentRecord));
    await tester.pumpAndSettle();

    expect(bills.bill.nextDueDate, DateTime(2027, 2, 10));
    expect(transactions.rows, isEmpty);
    expect(find.text(l10n.paymentHistory), findsOneWidget);
    expect(find.textContaining('10 de fev. de 2027'), findsOneWidget);
  });

  testWidgets('a part of an income leaves the rest pending or lets it go', (
    tester,
  ) async {
    bills.bill = bills.bill.copyWith(isIncome: true, amountCents: 200000);
    final l10n = await pump(tester, const RecurringDetailScreen(paymentId: 1));
    Future<void> receive(String amount, String rest) async {
      await tester.tap(find.text('Recebi'));
      await tester.pumpAndSettle();
      expect(find.text(rest), findsNothing);
      await tester.enterText(find.byType(TextField), amount);
      await tester.pumpAndSettle();
      await tester.tap(find.text(rest));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.paymentRecordReceived));
      await tester.pumpAndSettle();
    }

    await receive('1500', l10n.restPending);
    expect(bills.bill.nextDueDate, DateTime(2027, 1, 10));
    expect(transactions.rows.single.type, TransactionType.income);
    expect(find.textContaining('Faltam MT 500,00'), findsWidgets);

    await receive('300', l10n.restForgiven);
    expect(bills.bill.nextDueDate, DateTime(2027, 2, 10));
    expect(find.textContaining('MT 200,00 perdoados'), findsOneWidget);
  });

  testWidgets('a swipe takes a payment back', (tester) async {
    final l10n = await pump(tester, const DebtDetailScreen(debtId: 1));
    await tester.drag(
      find.byKey(const Key('payment-0')),
      const Offset(-600, 0),
    );
    await tester.pumpAndSettle();
    expect(debts.debt.payments.single.amountCents, 10000);
    await tester.tap(find.text(l10n.undo));
    await tester.pumpAndSettle();
    expect(debts.debt.payments, hasLength(2));
  });

  for (final (name, theme) in [
    ('light', AgendaTheme.light),
    ('dark', AgendaTheme.dark),
  ]) {
    testWidgets('pages and sheet can be read and tapped: $name', (
      tester,
    ) async {
      final problems = <String>[];
      for (final page in const [
        DebtDetailScreen(debtId: 1),
        RecurringDetailScreen(paymentId: 1),
      ]) {
        await pump(tester, page, theme: theme);
        problems.addAll(await screenProblems(tester, '${page.runtimeType}'));
        await tester.tap(find.byType(FilledButton));
        await tester.pumpAndSettle();
        expect(find.byType(PaySheet), findsOneWidget);
        problems.addAll(await screenProblems(tester, 'sheet'));
      }
      expect(problems, isEmpty, reason: problems.join('\n'));
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('320 px and 200% text do not overflow: $name $locale', (
        tester,
      ) async {
        for (final page in const [
          DebtDetailScreen(debtId: 1),
          RecurringDetailScreen(paymentId: 1),
        ]) {
          await pump(
            tester,
            page,
            size: const Size(320, 568),
            text: 2,
            locale: locale,
            theme: theme,
          );
          expect(tester.takeException(), isNull);
          await tester.tap(find.byType(FilledButton));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      });
    }
  }
}
