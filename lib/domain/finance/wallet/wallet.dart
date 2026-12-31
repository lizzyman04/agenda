/// Money moved out of a wallet into another one.
class WalletTransfer {
  const WalletTransfer({
    required this.toWalletId,
    required this.amountCents,
    required this.date,
  });

  final int toWalletId;

  /// In the smallest currency unit. Never double.
  final int amountCents;
  final DateTime date;
}

/// Where money is kept: cash, a bank account, a mobile money account.
///
/// Pure Dart — zero Flutter and zero Isar imports.
class Wallet {
  const Wallet({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    this.isDefault = false,
    this.transfers = const [],
    this.deletedAt,
  });

  /// Isar auto-increment id (0 for unsaved wallets).
  final int id;

  /// Empty on the default wallet until the user names it.
  final String name;

  /// The wallet of every transaction that does not name one.
  final bool isDefault;

  /// What went from this wallet to others, oldest first.
  final List<WalletTransfer> transfers;

  /// Non-null = soft-deleted; its money counts in the default wallet.
  final DateTime? deletedAt;

  final DateTime createdAt;
  final DateTime updatedAt;

  Wallet copyWith({
    String? name,
    List<WalletTransfer>? transfers,
    DateTime? deletedAt,
    DateTime? updatedAt,
  }) => Wallet(
    id: id,
    name: name ?? this.name,
    isDefault: isDefault,
    transfers: transfers ?? this.transfers,
    deletedAt: deletedAt ?? this.deletedAt,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
