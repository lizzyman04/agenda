import 'dart:convert';

import 'package:agenda/data/backup/json/json_fields.dart';
import 'package:agenda/data/backup/json/transaction_json_codec.dart';
import 'package:agenda/data/finance/transaction/transaction_model.dart';
import 'package:agenda/data/finance/wallet/wallet_model.dart';
import 'package:flutter_test/flutter_test.dart';

final _day = DateTime(2026, 12, 31, 10, 30);

JsonObjectReader _wire(Map<String, Object?> json) =>
    JsonObjectReader.fromObject(jsonDecode(jsonEncode(json)));

void main() {
  test('a wallet survives a backup with its transfers', () {
    final wallet =
        WalletModel()
          ..id = 3
          ..name = 'M-Pesa'
          ..isDefault = true
          ..transfers = [
            WalletTransferEmbedded()
              ..toWalletId = 4
              ..amountCents = 2500
              ..date = _day,
          ]
          ..deletedAt = _day
          ..createdAt = _day
          ..updatedAt = _day;
    final json = walletToJson(wallet);
    expect(walletToJson(walletFromJson(_wire(json))), json);
  });

  test('a transaction keeps its wallet; an older one has none', () {
    final json = transactionToJson(
      TransactionModel()
        ..id = 1
        ..type = TransactionType.expense
        ..amountCents = 100
        ..categoryId = 1
        ..walletId = 3
        ..date = _day
        ..createdAt = _day
        ..updatedAt = _day,
    );
    expect(transactionFromJson(_wire(json)).walletId, 3);
    json.remove('walletId');
    expect(transactionFromJson(_wire(json)).walletId, isNull);
  });
}
