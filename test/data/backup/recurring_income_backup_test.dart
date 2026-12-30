import 'package:agenda/data/backup/json/json_fields.dart';
import 'package:agenda/data/backup/json/payment_json_codec.dart';
import 'package:agenda/data/finance/payment/payment_record_model.dart';
import 'package:agenda/data/finance/recurring/recurring_payment_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final day = DateTime(2026, 3, 23);
  RecurringPaymentModel income() =>
      RecurringPaymentModel()
        ..id = 4
        ..title = 'Subscription'
        ..amountCents = 200000
        ..isIncome = true
        ..categoryId = 3
        ..cycle = RecurringCycle.monthly
        ..nextDueDate = day
        ..createdAt = day
        ..updatedAt = day
        ..payments = [
          PaymentRecordModel()
            ..amountCents = 150000
            ..date = day
            ..dueDate = day
            ..expectedCents = 200000
            ..isPartial = true,
        ];

  test('income and open parts survive a backup', () {
    final json = paymentToJson(income());
    final back = paymentFromJson(JsonObjectReader.fromObject(json, 'x'));
    expect(back.isIncome, isTrue);
    expect(back.payments.single.isPartial, isTrue);
    expect(back.payments.single.expectedCents, 200000);
  });

  test('a backup from before stays a bill, fully paid', () {
    final json = paymentToJson(income())..remove('isIncome');
    final record = (json['payments']! as List).single as Map<String, Object?>;
    record
      ..remove('expectedCents')
      ..remove('isPartial');
    final back = paymentFromJson(JsonObjectReader.fromObject(json, 'x'));
    expect(back.isIncome, isFalse);
    expect(back.payments.single.isPartial, isFalse);
    expect(back.payments.single.expectedCents, isNull);
  });
}
