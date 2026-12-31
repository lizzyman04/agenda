import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/payment/payment_record.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:injectable/injectable.dart';

/// What the user typed about a payment. A category asks for a transaction
/// too.
typedef PaymentEntry =
    ({int amountCents, DateTime date, int? categoryId, int? walletId});

/// Puts everything back as it was before a payment was added or removed.
typedef PaymentUndo = Future<void> Function();

/// Keeps a payment and the transaction that goes with it in step, so the
/// balance stays right.
@injectable
class PaymentLedger {
  const PaymentLedger(this._transactions);

  final TransactionRepository _transactions;

  /// Books the transaction [entry] asks for, then saves the payment.
  Future<PaymentUndo?> record(
    PaymentEntry entry,
    TransactionType type,
    String title,
    DateTime dueDate,
    Future<bool> Function(PaymentRecord payment) save,
    Future<bool> Function() restore,
  ) async {
    int? transactionId;
    if (entry.categoryId case final categoryId?) {
      final now = DateTime.now();
      final booked = await _transactions.createTransaction(
        Transaction(
          id: 0,
          type: type,
          amountCents: entry.amountCents,
          categoryId: categoryId,
          walletId: entry.walletId,
          date: entry.date,
          note: title,
          createdAt: now,
          updatedAt: now,
        ),
      );
      if (booked is! Success<Transaction>) return null;
      transactionId = booked.value.id;
    }
    final saved = await save(
      PaymentRecord(
        amountCents: entry.amountCents,
        date: entry.date,
        dueDate: dueDate,
        transactionId: transactionId,
      ),
    );
    if (!saved) {
      await _drop(transactionId);
      return null;
    }
    return () async {
      if (await restore()) await _drop(transactionId);
    };
  }

  /// Saves the record without [payment], then deletes its transaction.
  Future<PaymentUndo?> remove(
    PaymentRecord payment,
    Future<bool> Function() save,
    Future<bool> Function() restore,
  ) async {
    if (!await save()) return null;
    final id = payment.transactionId;
    final linked = id == null ? null : await _transactions.getTransaction(id);
    // One the user had already deleted stays deleted.
    final kept =
        linked is Success<Transaction> && linked.value.deletedAt == null
            ? linked.value
            : null;
    await _drop(kept?.id);
    return () async {
      if (await restore() && kept != null) {
        await _transactions.updateTransaction(kept);
      }
    };
  }

  Future<void> _drop(int? id) async {
    if (id != null) await _transactions.softDelete(id);
  }
}
