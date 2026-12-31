import 'package:agenda/application/finance/wallet/money_mover.dart';
import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/data/database/isar_service.dart';
import 'package:agenda/data/finance/transaction/transaction_dao.dart';
import 'package:agenda/data/finance/transaction/transaction_mapper.dart';
import 'package:agenda/data/finance/transaction/transaction_model.dart'
    show TransactionModelSchema;
import 'package:agenda/data/finance/wallet/wallet_dao.dart';
import 'package:agenda/data/finance/wallet/wallet_mapper.dart';
import 'package:agenda/data/finance/wallet/wallet_model.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:agenda/infrastructure/finance/transaction_repository_impl.dart';
import 'package:agenda/infrastructure/finance/wallet_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/isar_test_harness.dart';

class _Service extends Mock implements IsarService {}

T _ok<T>(Result<T> result) => (result as Success<T>).value;

void main() {
  late IsarTestHarness harness;
  late WalletRepositoryImpl wallets;
  late TransactionRepositoryImpl transactions;
  late WalletCubit cubit;
  late MoneyMover mover;
  final day = DateTime(2026, 12, 31);

  setUp(() async {
    harness = IsarTestHarness();
    final isar = await harness.open([
      WalletModelSchema,
      TransactionModelSchema,
    ]);
    final service = _Service();
    when(() => service.db).thenReturn(isar);
    wallets = WalletRepositoryImpl(WalletDao(service), const WalletMapper());
    transactions = TransactionRepositoryImpl(
      TransactionDao(service),
      const TransactionMapper(),
    );
    SharedPreferences.setMockInitialValues({});
    cubit = WalletCubit(
      wallets,
      transactions,
      await SharedPreferences.getInstance(),
    );
    mover = MoneyMover(transactions, wallets);
    await cubit.start();
  });

  tearDown(() async {
    await cubit.close();
    await harness.close();
  });

  Future<void> earn(int cents, [int? walletId]) async => _ok(
    await transactions.createTransaction(
      Transaction(
        id: 0,
        type: TransactionType.income,
        amountCents: cents,
        categoryId: 1,
        walletId: walletId,
        date: day,
        createdAt: day,
        updatedAt: day,
      ),
    ),
  );

  Future<Map<int, int>> balances() async {
    await cubit.start();
    return cubit.state.balances;
  }

  Wallet named(String name) =>
      cubit.state.wallets.firstWhere((w) => w.name == name);

  test('one default wallet is created, once, with what was recorded', () async {
    await earn(700);
    final all = await Future.wait([wallets.getWallets(), wallets.getWallets()]);
    expect(all.map((r) => _ok(r).length), [1, 1]);
    expect((await balances()).values, [700]);
    expect(cubit.state.wallets.single.isDefault, isTrue);
  });

  test('wallets are created, renamed and deleted; no money is lost', () async {
    expect(await cubit.create('  M-Pesa '), isTrue);
    expect(await cubit.create('  '), isFalse);
    final mpesa = named('M-Pesa');
    await earn(300, mpesa.id);
    await cubit.markUsed(mpesa.id);
    expect(cubit.state.lastUsedId, mpesa.id);

    expect(await cubit.rename(cubit.state.wallets.first, 'Cash'), isTrue);
    expect(named('Cash').isDefault, isTrue);
    expect(await cubit.delete(named('Cash')), isFalse);

    expect(await cubit.delete(mpesa), isTrue);
    expect(await balances(), {named('Cash').id: 300});
    expect(cubit.state.lastUsedId, named('Cash').id);
  });

  test('money moves between wallets and back', () async {
    await cubit.create('Bank');
    final from = cubit.state.wallets.first.id;
    final to = named('Bank').id;
    await earn(1000);
    Future<Future<void> Function()?> move(int cents) => mover.toWallet(
      fromId: from,
      toId: to,
      amountCents: cents,
      date: day,
    );
    final undo = await move(400);
    await move(100);
    expect(await balances(), {from: 500, to: 500});
    await undo!();
    expect(await balances(), {from: 900, to: 100});
    expect(
      await mover.toWallet(fromId: to, toId: to, amountCents: 1, date: day),
      isNull,
    );
  });

  test('a fee is spent by the wallet that pays it, and undone too', () async {
    await cubit.create('M-Pesa');
    final from = cubit.state.wallets.first.id;
    final to = named('M-Pesa').id;
    await earn(1000000);
    Future<Future<void> Function()?> move(int payer, int? category) async =>
        mover.addFee(
          (await mover.toWallet(
            fromId: from,
            toId: to,
            amountCents: 600000,
            date: day,
          ))!,
          note: 'Fee',
          walletId: payer,
          amountCents: 3500,
          date: day,
          categoryId: category,
        );
    final undo = await move(from, 1);
    expect(await balances(), {from: 396500, to: 600000});
    await undo!();
    expect(await balances(), {from: 1000000, to: 0});

    final onTarget = await move(to, 1);
    expect(await balances(), {from: 400000, to: 596500});
    await onTarget!();

    // Without its fee the move does not stay either.
    expect(await move(from, null), isNull);
    expect(await balances(), {from: 1000000, to: 0});
  });

  test('money moved to a goal leaves the wallet, linked to the goal', () async {
    await earn(1000);
    final id = cubit.state.wallets.first.id;
    final undo = await mover.toGoal(
      goalId: 5,
      title: 'Trip',
      walletId: id,
      amountCents: 250,
      date: day,
      categoryId: 1,
    );
    expect(await balances(), {id: 750});
    final linked = _ok(await transactions.getByLinkedGoal(5)).single;
    expect((linked.amountCents, linked.walletId), (250, id));
    expect(linked.isSpending, isFalse);
    await undo!();
    expect(await balances(), {id: 1000});
  });
}
