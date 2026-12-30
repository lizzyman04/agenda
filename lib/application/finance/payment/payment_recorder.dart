import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_direction.dart';
import 'package:agenda/domain/finance/debt/debt_payments.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/payment/payment_record.dart';
import 'package:agenda/domain/finance/recurring/ask_later.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment_repository.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:injectable/injectable.dart';

/// Records and takes back payments of debts and recurring payments.
///
/// Every method answers null when nothing was saved.
@injectable
class PaymentRecorder {
  const PaymentRecorder(this._debts, this._recurring, this._ledger);

  final DebtRepository _debts;
  final RecurringPaymentRepository _recurring;
  final PaymentLedger _ledger;

  Future<PaymentUndo?> payDebt(int id, PaymentEntry entry) async {
    final found = await _debts.getDebt(id);
    if (found is! Success<Debt>) return null;
    final debt = found.value;
    final type =
        debt.direction == DebtDirection.toPay
            ? TransactionType.expense
            : TransactionType.income;
    return _ledger.record(
      entry,
      type,
      debt.title,
      debt.dueDate,
      (payment) => _saveDebt(debt.withPayments([...debt.payments, payment])),
      () => _saveDebt(debt),
    );
  }

  /// Records [entry] for the open due date. With [restPending] that date
  /// stays open for the rest; without it, what is missing is let go.
  Future<PaymentUndo?> payRecurring(
    int id,
    PaymentEntry entry, {
    bool restPending = false,
  }) async {
    final found = await _recurring.getPayment(id);
    if (found is! Success<RecurringPayment>) return null;
    final bill = found.value;
    return _ledger.record(
      entry,
      bill.isIncome ? TransactionType.income : TransactionType.expense,
      bill.title,
      bill.nextDueDate,
      (payment) => _saveRecurring(
        bill.withPayment(
          PaymentRecord(
            amountCents: payment.amountCents,
            date: payment.date,
            dueDate: payment.dueDate,
            transactionId: payment.transactionId,
            expectedCents: bill.amountCents,
            isPartial: restPending && payment.amountCents < bill.remainingCents,
          ),
        ),
      ),
      () => _saveRecurring(bill),
    );
  }

  /// Puts off the question of whether it was paid until later today.
  Future<PaymentUndo?> notYet(int id, DateTime now) async {
    final found = await _recurring.getPayment(id);
    if (found is! Success<RecurringPayment>) return null;
    final bill = found.value;
    final saved = await _saveRecurring(bill.copyWith(askAgainAt: askLater(now)));
    return saved ? () async => _saveRecurring(bill) : null;
  }

  Future<PaymentUndo?> removeFromDebt(int id, int index) async {
    final found = await _debts.getDebt(id);
    if (found is! Success<Debt>) return null;
    final debt = found.value;
    return _ledger.remove(
      debt.payments[index],
      () => _saveDebt(debt.withPayments([...debt.payments]..removeAt(index))),
      () => _saveDebt(debt),
    );
  }

  Future<PaymentUndo?> removeFromRecurring(int id, int index) async {
    final found = await _recurring.getPayment(id);
    if (found is! Success<RecurringPayment>) return null;
    final bill = found.value;
    return _ledger.remove(
      bill.payments[index],
      () => _saveRecurring(bill.withoutPayment(index)),
      () => _saveRecurring(bill),
    );
  }

  Future<bool> _saveDebt(Debt debt) async =>
      await _debts.updateDebt(debt) is Success<Debt>;

  Future<bool> _saveRecurring(RecurringPayment payment) async =>
      await _recurring.updatePayment(payment) is Success<RecurringPayment>;
}
