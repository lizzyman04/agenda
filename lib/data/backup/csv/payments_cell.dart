import 'dart:convert';

import 'package:agenda/data/backup/csv/csv_row_reader.dart';
import 'package:agenda/data/backup/json/json_fields.dart';
import 'package:agenda/data/backup/json/payment_record_codec.dart';
import 'package:agenda/data/finance/payment/payment_record_model.dart';

/// CSV column with the payments of a debt or a recurring payment.
const String paymentsColumn = 'payments_json';

/// Longest list cell a CSV row may carry. Years of daily payments pass the
/// limit of ordinary text.
const int maxListCellLength = 2000000;

/// The payments of a debt or recurring payment as one cell.
String paymentsToCsv(List<PaymentRecordModel> payments) =>
    jsonEncode(paymentsToJson(payments, withTransactions: false));

/// The payments of a CSV row. The cell content is never put in the error.
List<PaymentRecordModel> paymentsFromCsv(CsvRowReader r) {
  final text = r.optText(paymentsColumn, maxLength: maxListCellLength);
  if (text == null) return [];
  Object? decoded;
  try {
    decoded = jsonDecode(text);
  } on FormatException {
    r.fail(paymentsColumn, 'invalid JSON');
  }
  if (decoded is! List) r.fail(paymentsColumn, 'expected a JSON array');
  try {
    return [
      for (final (i, value) in decoded.indexed)
        paymentRecordFromJson(
          JsonObjectReader.fromObject(value, '$paymentsColumn[$i]'),
        )..transactionId = null,
    ];
  } on FormatException catch (e) {
    r.fail(paymentsColumn, e.message);
  }
}
