import 'package:isar_community/isar.dart';

part 'wallet_model.g.dart';

/// Money moved out of the wallet that holds it.
@embedded
class WalletTransferEmbedded {
  WalletTransferEmbedded();

  int toWalletId = 0;

  /// Amount in smallest currency unit (cents). Never double.
  int amountCents = 0;
  late DateTime date;
}

/// Isar @Collection for wallets.
@Collection()
class WalletModel {
  Id id = Isar.autoIncrement;

  /// Empty on the default wallet until the user names it.
  late String name;
  bool isDefault = false;

  /// Isar reads this back as a fixed-length list: build a new list to change
  /// it, never call `.add()`.
  List<WalletTransferEmbedded> transfers = List.empty(growable: true);

  /// Soft delete — non-null means this wallet is deleted.
  DateTime? deletedAt;

  late DateTime createdAt;
  late DateTime updatedAt;
}
