import 'package:agenda/data/finance/wallet/wallet_model.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';

/// Converts between [WalletModel] (Isar) and [Wallet] (domain).
class WalletMapper {
  const WalletMapper();

  Wallet toDomain(WalletModel m) => Wallet(
    id: m.id,
    name: m.name,
    isDefault: m.isDefault,
    transfers: [
      for (final t in m.transfers)
        WalletTransfer(
          toWalletId: t.toWalletId,
          amountCents: t.amountCents,
          date: t.date,
        ),
    ],
    deletedAt: m.deletedAt,
    createdAt: m.createdAt,
    updatedAt: m.updatedAt,
  );

  WalletModel toModel(Wallet wallet) {
    final model =
        WalletModel()
          ..name = wallet.name
          ..isDefault = wallet.isDefault
          ..transfers = [
            for (final t in wallet.transfers)
              WalletTransferEmbedded()
                ..toWalletId = t.toWalletId
                ..amountCents = t.amountCents
                ..date = t.date,
          ]
          ..deletedAt = wallet.deletedAt
          ..createdAt = wallet.createdAt
          ..updatedAt = wallet.updatedAt;
    // Id 0 would overwrite a record; leave it to auto-increment.
    if (wallet.id != 0) model.id = wallet.id;
    return model;
  }
}
