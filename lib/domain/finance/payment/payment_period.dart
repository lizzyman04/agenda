import 'package:agenda/domain/finance/payment/payment_record.dart';

/// Everything paid for one due date of a recurring entry.
class PaymentPeriod {
  const PaymentPeriod(this.records, {this.previousCents});

  /// Oldest first; more than one when it was paid in parts.
  final List<PaymentRecord> records;

  /// What the period before added up to, or null for the first.
  final int? previousCents;

  DateTime get dueDate => records.last.dueDate;

  int get paidCents => records.fold(0, (sum, r) => sum + r.amountCents);

  /// Whether the rest is still to come.
  bool get isOpen => records.last.isPartial;

  /// What was let go when it closed below the expected amount.
  int get forgivenCents {
    final expected = records.last.expectedCents;
    if (isOpen || expected == null || paidCents >= expected) return 0;
    return expected - paidCents;
  }

  /// How much it rose or fell since the period before; null while open.
  int? get changeCents {
    final before = previousCents;
    return isOpen || before == null ? null : paidCents - before;
  }
}

/// [records], oldest first, grouped by the due date they belong to.
List<PaymentPeriod> paymentPeriods(List<PaymentRecord> records) {
  final periods = <PaymentPeriod>[];
  var open = <PaymentRecord>[];
  void close() {
    if (open.isEmpty) return;
    final before = periods.lastOrNull?.paidCents;
    periods.add(PaymentPeriod(open, previousCents: before));
    open = [];
  }

  for (final record in records) {
    open.add(record);
    if (!record.isPartial) close();
  }
  close();
  return periods;
}
