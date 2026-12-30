/// One payment made towards a debt or a recurring payment.
///
/// Value object, stored as a list on `Debt` and `RecurringPayment`. Comparing
/// [date] with [dueDate] tells how the user keeps to what was agreed.
class PaymentRecord {
  const PaymentRecord({
    required this.amountCents,
    required this.date,
    required this.dueDate,
    this.transactionId,
    this.expectedCents,
    this.isPartial = false,
  });

  /// Amount in the smallest currency unit (cents). Never a double.
  final int amountCents;

  /// The day it was paid.
  final DateTime date;

  /// When it was due, as it stood at the time. Later edits do not change it.
  final DateTime dueDate;

  /// The transaction created with it, when the user asked for one.
  final int? transactionId;

  /// What a recurring entry was expected to bring or cost at the time. Null
  /// for a debt and for payments older than this field.
  final int? expectedCents;

  /// Whether the rest is still to come. When false, what is missing was let
  /// go.
  final bool isPartial;

  /// Whole days between the due date and the payment; negative when early.
  int get daysLate =>
      DateTime.utc(date.year, date.month, date.day)
          .difference(DateTime.utc(dueDate.year, dueDate.month, dueDate.day))
          .inDays;
}
