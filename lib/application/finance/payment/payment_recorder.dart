import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_direction.dart';
import 'package:agenda/domain/finance/debt/debt_payments.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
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

  Future<PaymentUndo?> payRecurring(int id, PaymentEntry entry) async {
    final found = await _recurring.getPayment(id);
    if (found is! Success<RecurringPayment>) return null;
    final bill = found.value;
    return _ledger.record(
      entry,
      TransactionType.expense,
      bill.title,
      bill.nextDueDate,
      (payment) => _saveRecurring(bill.withPayment(payment)),
      () => _saveRecurring(bill),
    );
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
