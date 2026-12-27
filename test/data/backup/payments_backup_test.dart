import 'package:agenda/data/backup/csv/csv_row_reader.dart';
import 'package:agenda/data/backup/csv/payments_cell.dart';
import 'package:agenda/data/backup/json/debt_json_codec.dart';
import 'package:agenda/data/backup/json/json_fields.dart';
import 'package:agenda/data/finance/debt/debt_model.dart';
import 'package:agenda/data/finance/payment/payment_record_model.dart';
import 'package:flutter_test/flutter_test.dart';

final _day = DateTime(2026, 3, 5);

PaymentRecordModel _payment([int cents = 400]) =>
    PaymentRecordModel()
      ..amountCents = cents
      ..date = _day
      ..dueDate = DateTime(2026, 3)
      ..transactionId = 9;

DebtModel _debt() =>
    DebtModel()
      ..id = 1
      ..title = 'Loan'
      ..amountCents = 1000
      ..direction = DebtDirection.toPay
      ..counterparty = ''
      ..dueDate = _day
      ..payments = [_payment()]
      ..createdAt = _day
      ..updatedAt = _day;

CsvRowReader _row(String cell) =>
    CsvRowReader(const [paymentsColumn], [cell], 2);

void main() {
  test('JSON keeps every field of a payment', () {
    final read = debtFromJson(JsonObjectReader(debtToJson(_debt())));
    final p = read.payments.single;
    expect((p.amountCents, p.date, p.dueDate, p.transactionId), (
      400,
      _day,
      DateTime(2026, 3),
      9,
    ));
  });

  test('a file from before payments were kept still opens', () {
    final json = debtToJson(_debt())..remove('payments');
    expect(debtFromJson(JsonObjectReader(json)).payments, isEmpty);
  });

  test('CSV keeps the payments and drops the transaction link', () {
    final read = paymentsFromCsv(_row(paymentsToCsv([_payment()])));
    expect(read.single.amountCents, 400);
    expect(read.single.dueDate, DateTime(2026, 3));
    expect(read.single.transactionId, isNull);
  });

  test('ten years of daily payments fit in a cell', () {
    final cell = paymentsToCsv([
      for (var i = 0; i < 3650; i++) _payment(i + 1),
    ]);
    expect(paymentsFromCsv(_row(cell)), hasLength(3650));
  });

  test('a broken cell is refused without quoting it', () {
    expect(
      () => paymentsFromCsv(_row('secret')),
      throwsA(
        isA<Exception>().having(
          (e) => '$e',
          'message',
          isNot(contains('secret')),
        ),
      ),
    );
  });
}
