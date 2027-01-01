import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:agenda/domain/finance/wallet/wallet_repository.dart';
import 'package:injectable/injectable.dart';

/// Moves money out of a wallet: into a goal or into another wallet. Net worth
/// stays the same, and neither counts as spending; only a fee does. Also
/// records a deposit or a withdrawal.
///
/// Every method answers null when nothing was saved.
@injectable
class MoneyMover {
  const MoneyMover(this._transactions, this._wallets);

  final TransactionRepository _transactions;
  final WalletRepository _wallets;

  /// An expense linked to the goal: it leaves the balance and counts as
  /// saved. [categoryId] is only there because a transaction needs one.
  Future<PaymentUndo?> toGoal({
    required int goalId,
    required String title,
    required int? walletId,
    required int amountCents,
    required DateTime date,
    required int categoryId,
  }) => record(
    type: TransactionType.expense,
    walletId: walletId,
    amountCents: amountCents,
    categoryId: categoryId,
    date: date,
    note: title,
    goalId: goalId,
  );

  /// Money that enters or leaves [walletId], as an ordinary transaction.
  Future<PaymentUndo?> record({
    required TransactionType type,
    required int? walletId,
    required int amountCents,
    required int categoryId,
    required DateTime date,
    String? note,
    int? goalId,
  }) async {
    final now = DateTime.now();
    final saved = await _transactions.createTransaction(
      Transaction(
        id: 0,
        type: type,
        amountCents: amountCents,
        categoryId: categoryId,
        date: date,
        note: note,
        linkedGoalId: goalId,
        walletId: walletId,
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (saved is! Success<Transaction>) return null;
    return () async => _transactions.softDelete(saved.value.id);
  }

  Future<PaymentUndo?> toWallet({
    required int fromId,
    required int toId,
    required int amountCents,
    required DateTime date,
  }) async {
    if (fromId == toId) return null;
    final from = await _find(fromId);
    if (from == null) return null;
    final transfer = WalletTransfer(
      toWalletId: toId,
      amountCents: amountCents,
      date: date,
    );
    final saved = await _wallets.saveWallet(
      from.copyWith(transfers: [...from.transfers, transfer]),
    );
    if (saved is! Success<Wallet>) return null;
    final index = from.transfers.length;
    return () async {
      // Read again: the wallet may have changed since.
      final current = await _find(fromId);
      if (current == null || current.transfers.length <= index) return;
      await _wallets.saveWallet(
        current.copyWith(transfers: [...current.transfers]..removeAt(index)),
      );
    };
  }

  /// Books what a move cost and undoes it together with the move. Without the
  /// fee the move is undone, so both are saved or neither is.
  Future<PaymentUndo?> addFee(
    PaymentUndo undoMove, {
    required String note,
    required int walletId,
    required int amountCents,
    required DateTime date,
    required int? categoryId,
  }) async {
    if (categoryId != null) {
      final undoFee = await record(
        type: TransactionType.expense,
        walletId: walletId,
        amountCents: amountCents,
        categoryId: categoryId,
        date: date,
        note: note,
      );
      if (undoFee != null) {
        return () async {
          await undoFee();
          await undoMove();
        };
      }
    }
    await undoMove();
    return null;
  }

  Future<Wallet?> _find(int id) async => switch (await _wallets.getWallets()) {
    Success<List<Wallet>>(:final value) =>
      value.where((w) => w.id == id).firstOrNull,
    Err<List<Wallet>>() => null,
  };
}
