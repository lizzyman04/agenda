import 'package:agenda/data/backup/json/json_fields.dart';
import 'package:agenda/data/finance/transaction/transaction_model.dart';
import 'package:agenda/data/finance/wallet/wallet_model.dart';

/// Encodes a [TransactionModel] with explicit keys.
Map<String, Object?> transactionToJson(TransactionModel m) => {
  'id': m.id,
  'type': m.type.name,
  'amountCents': m.amountCents,
  'categoryId': m.categoryId,
  'date': encodeJsonDate(m.date),
  'note': m.note,
  'linkedGoalId': m.linkedGoalId,
  'walletId': m.walletId,
  'deletedAt': encodeJsonDateOrNull(m.deletedAt),
  'createdAt': encodeJsonDate(m.createdAt),
  'updatedAt': encodeJsonDate(m.updatedAt),
};

/// Strictly decodes a [TransactionModel], keeping the explicit `id`.
TransactionModel transactionFromJson(JsonObjectReader r) =>
    TransactionModel()
      ..id = r.requireInt('id')
      ..type = r.requireEnum('type', TransactionType.values)
      ..amountCents = r.requireInt('amountCents')
      ..categoryId = r.requireInt('categoryId')
      ..date = r.requireDate('date')
      ..note = r.optString('note')
      ..linkedGoalId = r.optInt('linkedGoalId')
      ..walletId = r.optInt('walletId')
      ..deletedAt = r.optDate('deletedAt')
      ..createdAt = r.requireDate('createdAt')
      ..updatedAt = r.requireDate('updatedAt');

/// Encodes a [WalletModel], transfers in order.
Map<String, Object?> walletToJson(WalletModel m) => {
  'id': m.id,
  'name': m.name,
  'isDefault': m.isDefault,
  'transfers': [
    for (final t in m.transfers)
      {
        'toWalletId': t.toWalletId,
        'amountCents': t.amountCents,
        'date': encodeJsonDate(t.date),
      },
  ],
  'deletedAt': encodeJsonDateOrNull(m.deletedAt),
  'createdAt': encodeJsonDate(m.createdAt),
  'updatedAt': encodeJsonDate(m.updatedAt),
};

/// Strictly decodes a [WalletModel], keeping the explicit `id`.
WalletModel walletFromJson(JsonObjectReader r) =>
    WalletModel()
      ..id = r.requireInt('id')
      ..name = r.requireString('name')
      ..isDefault = r.requireBool('isDefault')
      ..transfers = [
        for (final t in r.requireList('transfers'))
          WalletTransferEmbedded()
            ..toWalletId = t.requireInt('toWalletId')
            ..amountCents = t.requireInt('amountCents')
            ..date = t.requireDate('date'),
      ]
      ..deletedAt = r.optDate('deletedAt')
      ..createdAt = r.requireDate('createdAt')
      ..updatedAt = r.requireDate('updatedAt');
