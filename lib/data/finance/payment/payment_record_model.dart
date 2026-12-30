import 'package:agenda/domain/finance/payment/payment_record.dart';
import 'package:isar_community/isar.dart';

part 'payment_record_model.g.dart';

/// A payment stored inside its debt or recurring payment.
///
/// A list loaded from Isar has a fixed length: build a new one to add to it.
@embedded
class PaymentRecordModel {
  PaymentRecordModel();

  factory PaymentRecordModel.of(PaymentRecord p) =>
      PaymentRecordModel()
        ..amountCents = p.amountCents
        ..date = p.date
        ..dueDate = p.dueDate
        ..transactionId = p.transactionId
        ..expectedCents = p.expectedCents
        ..isPartial = p.isPartial;

  int amountCents = 0;
  late DateTime date;
  late DateTime dueDate;
  int? transactionId;
  int? expectedCents;
  bool isPartial = false;

  PaymentRecord toDomain() => PaymentRecord(
    amountCents: amountCents,
    date: date,
    dueDate: dueDate,
    transactionId: transactionId,
    expectedCents: expectedCents,
    isPartial: isPartial,
  );
}
