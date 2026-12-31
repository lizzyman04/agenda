import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:agenda/domain/finance/wallet/wallet_balances.dart';
import 'package:flutter_test/flutter_test.dart';

final _day = DateTime(2026, 12, 31);

Wallet _wallet(
  int id, {
  bool isDefault = false,
  List<(int, int)> to = const [],
  DateTime? deletedAt,
}) => Wallet(
  id: id,
  name: 'w$id',
  isDefault: isDefault,
  transfers: [
    for (final (wallet, cents) in to)
      WalletTransfer(toWalletId: wallet, amountCents: cents, date: _day),
  ],
  deletedAt: deletedAt,
  createdAt: _day,
  updatedAt: _day,
);

Transaction _tx(int cents, {int? wallet, bool income = true, int? goal}) =>
    Transaction(
      id: 1,
      type: income ? TransactionType.income : TransactionType.expense,
      amountCents: cents,
      categoryId: 1,
      walletId: wallet,
      linkedGoalId: goal,
      date: _day,
      createdAt: _day,
      updatedAt: _day,
    );

void main() {
  test('income adds, expenses take, and no wallet means the default', () {
    expect(
      walletBalances(
        [_wallet(1, isDefault: true), _wallet(2)],
        [_tx(500), _tx(300, wallet: 2), _tx(100, wallet: 2, income: false)],
      ),
      {1: 500, 2: 200},
    );
  });

  test('a transfer moves money and keeps the total', () {
    final balances = walletBalances(
      [
        _wallet(1, isDefault: true, to: [(2, 200)]),
        _wallet(2),
      ],
      [_tx(500)],
    );
    expect(balances, {1: 300, 2: 200});
  });

  test('the money of a deleted or unknown wallet counts in the default', () {
    final balances = walletBalances(
      [
        _wallet(1, isDefault: true, to: [(2, 100)]),
        _wallet(2, to: [(3, 50)], deletedAt: _day),
        _wallet(3),
      ],
      [_tx(500), _tx(300, wallet: 2), _tx(40, wallet: 99)],
    );
    expect(balances, {1: 790, 3: 50});
    expect(balances.values.reduce((a, b) => a + b), 840);
  });

  test('money moved to a goal is not spending', () {
    expect(_tx(1, income: false).isSpending, isTrue);
    expect(_tx(1, income: false, goal: 1).isSpending, isFalse);
    expect(_tx(1).isSpending, isFalse);
  });
}
