import 'package:agenda/data/backup/json/json_fields.dart';
import 'package:agenda/data/finance/payment/payment_record_model.dart';

/// Encodes payments in order. Without [withTransactions] the link is left
/// out: a CSV file is imported on its own, where that id may name another
/// transaction.
List<Map<String, Object?>> paymentsToJson(
  List<PaymentRecordModel> payments, {
  bool withTransactions = true,
}) => [
  for (final p in payments)
    {
      'amountCents': p.amountCents,
      'date': encodeJsonDate(p.date),
      'dueDate': encodeJsonDate(p.dueDate),
      if (withTransactions) 'transactionId': p.transactionId,
      if (p.expectedCents != null) 'expectedCents': p.expectedCents,
      if (p.isPartial) 'isPartial': true,
    },
];

/// Strictly decodes the payments of [r]; a file without them has none.
List<PaymentRecordModel> paymentsFromJson(JsonObjectReader r) => [
  if (r.keys.contains('payments'))
    for (final p in r.requireList('payments')) paymentRecordFromJson(p),
];

/// Strictly decodes one payment.
PaymentRecordModel paymentRecordFromJson(JsonObjectReader r) =>
    PaymentRecordModel()
      ..amountCents = r.requireInt('amountCents')
      ..date = r.requireDate('date')
      ..dueDate = r.requireDate('dueDate')
      ..transactionId = r.optInt('transactionId')
      ..expectedCents = r.optInt('expectedCents')
      ..isPartial = r.keys.contains('isPartial') && r.requireBool('isPartial');
