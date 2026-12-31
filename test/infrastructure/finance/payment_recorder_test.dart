import 'package:agenda/data/finance/wallet/wallet_model.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/application/finance/payment/payment_recorder.dart';
import 'package:agenda/core/failures/failure.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/data/database/isar_service.dart';
import 'package:agenda/data/finance/debt/debt_dao.dart';
import 'package:agenda/data/finance/debt/debt_mapper.dart';
import 'package:agenda/data/finance/debt/debt_model.dart' show DebtModelSchema;
import 'package:agenda/data/finance/recurring/recurring_payment_dao.dart';
import 'package:agenda/data/finance/recurring/recurring_payment_mapper.dart';
import 'package:agenda/data/finance/recurring/recurring_payment_model.dart'
    show RecurringPaymentModelSchema;
import 'package:agenda/data/finance/transaction/transaction_dao.dart';
import 'package:agenda/data/finance/transaction/transaction_mapper.dart';
import 'package:agenda/data/finance/transaction/transaction_model.dart'
    show TransactionModelSchema;
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_direction.dart';
import 'package:agenda/domain/finance/debt/debt_payments.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/infrastructure/finance/debt_repository_impl.dart';
import 'package:agenda/infrastructure/finance/recurring_payment_repository_impl.dart';
import 'package:agenda/infrastructure/finance/transaction_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/isar_test_harness.dart';

class _Service extends Mock implements IsarService {}

class _FailingDebts extends Mock implements DebtRepository {}

T _ok<T>(Result<T> result) => (result as Success<T>).value;

void main() {
  late IsarTestHarness harness;
  late DebtRepositoryImpl debts;
  late RecurringPaymentRepositoryImpl bills;
  late TransactionRepositoryImpl transactions;
  late PaymentRecorder recorder;
  final day = DateTime(2026, 3, 5);
  final due = DateTime(2026, 3);

  setUp(() async {
    harness = IsarTestHarness();
    final isar = await harness.open([
      DebtModelSchema,
      RecurringPaymentModelSchema,
      WalletModelSchema,
      TransactionModelSchema,
    ]);
    final service = _Service();
    when(() => service.db).thenReturn(isar);
    debts = DebtRepositoryImpl(DebtDao(service), const DebtMapper());
    bills = RecurringPaymentRepositoryImpl(
      RecurringPaymentDao(service),
      const RecurringPaymentMapper(),
    );
    transactions = TransactionRepositoryImpl(
      TransactionDao(service),
      const TransactionMapper(),
    );
    recorder = PaymentRecorder(debts, bills, PaymentLedger(transactions));
  });

  tearDown(() => harness.close());

  Future<int> debt([DebtDirection way = DebtDirection.toPay]) async => _ok(
    await debts.createDebt(
      Debt(
        id: 0,
        title: 'Loan',
        amountCents: 1000,
        direction: way,
        counterparty: 'Ana',
        dueDate: due,
        isPaid: false,
        createdAt: day,
        updatedAt: day,
      ),
    ),
  ).id;

  Future<Debt> read(int id) async => _ok(await debts.getDebt(id));
  Future<List<Transaction>> booked() async =>
      _ok(await transactions.getAllTransactionsForAggregates());

  test('a debt is paid in parts, each with its expense', () async {
    final id = await debt();
    await recorder.payDebt(id, (amountCents: 400, date: day, categoryId: 7, walletId: null));
    expect((await read(id)).remainingCents, 600);
    await recorder.payDebt(id, (amountCents: 600, date: day, categoryId: 7, walletId: null));

    final paid = await read(id);
    expect((paid.isPaid, paid.payments.length), (true, 2));
    expect(paid.payments.first.daysLate, 4);
    final expenses = await booked();
    expect(expenses.map((t) => t.amountCents), unorderedEquals([400, 600]));
    expect(expenses.first.type, TransactionType.expense);
    expect((expenses.first.note, expenses.first.categoryId), ('Loan', 7));
  });

  test('money received is booked as income, or not at all', () async {
    final id = await debt(DebtDirection.toReceive);
    await recorder.payDebt(id, (amountCents: 100, date: day, categoryId: null, walletId: null));
    expect(await booked(), isEmpty);
    await recorder.payDebt(id, (amountCents: 100, date: day, categoryId: 2, walletId: null));
    expect((await booked()).single.type, TransactionType.income);
  });

  test('undo leaves the debt and the balance as they were', () async {
    final id = await debt();
    final undo = await recorder.payDebt(id, (
      amountCents: 1000,
      date: day,
      categoryId: 7, walletId: null,
    ));
    await undo!();
    final open = await read(id);
    expect((open.isPaid, open.payments.length, open.paidAt), (false, 0, null));
    expect(await booked(), isEmpty);
  });

  test('taking a payment back takes its expense, undo returns both', () async {
    final id = await debt();
    await recorder.payDebt(id, (amountCents: 1000, date: day, categoryId: 7, walletId: null));
    final undo = await recorder.removeFromDebt(id, 0);
    expect((await read(id)).isPaid, isFalse);
    expect(await booked(), isEmpty);
    await undo!();
    expect((await read(id)).isPaid, isTrue);
    expect(await booked(), hasLength(1));
  });

  test('the check records what was left and takes it back', () async {
    final id = await debt();
    await recorder.payDebt(id, (amountCents: 300, date: day, categoryId: null, walletId: null));
    final paid = _ok(await debts.togglePaid(id));
    expect(paid.payments.map((p) => p.amountCents), [300, 700]);
    final open = _ok(await debts.togglePaid(id));
    expect((open.isPaid, open.remainingCents), (false, 700));
  });

  test('a debt marked as paid without payments can be opened', () async {
    final id = await debt();
    final open = await read(id);
    await debts.updateDebt(open.copyWith(isPaid: true, paidAt: day));
    final back = _ok(await debts.togglePaid(id));
    expect((back.isPaid, back.paidAt), (false, null));
  });

  test('a bill moves to its next date and back', () async {
    final bill = _ok(
      await bills.createPayment(
        RecurringPayment(
          id: 0,
          title: 'Rent',
          amountCents: 5000,
          categoryId: 3,
          cycle: RecurringCycle.monthly,
          nextDueDate: due,
          isActive: true,
          createdAt: day,
          updatedAt: day,
        ),
      ),
    );
    const entry = (amountCents: 5000, categoryId: 3);
    await recorder.payRecurring(bill.id, (
      amountCents: entry.amountCents,
      date: day,
      categoryId: entry.categoryId, walletId: null,
    ));
    final paid = _ok(await bills.getPayment(bill.id));
    expect(paid.nextDueDate, DateTime(2026, 4));
    expect(paid.payments.single.dueDate, due);
    expect(await booked(), hasLength(1));

    await recorder.removeFromRecurring(bill.id, 0);
    final back = _ok(await bills.getPayment(bill.id));
    expect((back.nextDueDate, back.payments.length), (due, 0));
    expect(await booked(), isEmpty);
  });

  test('a payment that cannot be saved leaves no expense', () async {
    final id = await debt();
    final failing = _FailingDebts();
    final stored = await read(id);
    registerFallbackValue(stored);
    when(() => failing.getDebt(id)).thenAnswer((_) async => Success(stored));
    when(
      () => failing.updateDebt(any()),
    ).thenAnswer((_) async => const Err(DatabaseFailure('full')));
    final undo = await PaymentRecorder(
      failing,
      bills,
      PaymentLedger(transactions),
    ).payDebt(id, (amountCents: 100, date: day, categoryId: 7, walletId: null));
    expect(undo, isNull);
    expect(await booked(), isEmpty);
  });

  group('recurring income', () {
    Future<int> income() async => _ok(
      await bills.createPayment(
        RecurringPayment(
          id: 0,
          title: 'Subscription',
          amountCents: 200000,
          isIncome: true,
          categoryId: 3,
          cycle: RecurringCycle.monthly,
          nextDueDate: DateTime(2026, 3, 23),
          isActive: true,
          createdAt: day,
          updatedAt: day,
        ),
      ),
    ).id;
    Future<RecurringPayment> bill(int id) async =>
        _ok(await bills.getPayment(id));

    test('a part is booked as income and the rest stays open', () async {
      final id = await income();
      await recorder.payRecurring(id, (
        amountCents: 150000,
        date: day,
        categoryId: 3,
        walletId: null,
      ), restPending: true);
      final open = await bill(id);
      expect(open.isIncome, isTrue);
      expect(open.nextDueDate, DateTime(2026, 3, 23));
      expect(open.remainingCents, 50000);
      expect(open.payments.single.expectedCents, 200000);

      final undo = await recorder.payRecurring(id, (
        amountCents: 50000,
        date: day,
        categoryId: 3,
        walletId: null,
      ), restPending: true);
      expect((await bill(id)).nextDueDate, DateTime(2026, 4, 23));
      final found = await booked();
      expect(found.map((t) => t.type).toSet(), {TransactionType.income});
      expect(found.fold(0, (sum, t) => sum + t.amountCents), 200000);

      await undo!();
      expect((await bill(id)).remainingCents, 50000);
    });

    test('"not yet" is kept, can be undone and books nothing', () async {
      final id = await income();
      final undo = await recorder.notYet(id, DateTime(2026, 3, 23, 9));
      expect((await bill(id)).askAgainAt, DateTime(2026, 3, 23, 13));
      expect(await booked(), isEmpty);
      await undo!();
      expect((await bill(id)).askAgainAt, isNull);
    });
  });
}
