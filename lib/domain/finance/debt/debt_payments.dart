import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/payment/payment_record.dart';

/// What was paid of a debt and what is left.
extension DebtPayments on Debt {
  int get paidCents => payments.fold(0, (sum, p) => sum + p.amountCents);

  /// Zero once paid, never below.
  int get remainingCents {
    final left = amountCents - paidCents;
    return isPaid || left < 0 ? 0 : left;
  }

  /// This debt with [list] as its payments. It is paid when they cover it.
  Debt withPayments(List<PaymentRecord> list) {
    final paid = list.fold(0, (sum, p) => sum + p.amountCents);
    final settled = list.isNotEmpty && paid >= amountCents;
    return copyWith(
      payments: list,
      isPaid: settled,
      paidAt: settled ? list.last.date : null,
    );
  }
}
