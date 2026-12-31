import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:equatable/equatable.dart';

/// The active wallets, the default one first, and what each holds. Empty
/// until loaded, or when they cannot be read.
final class WalletState extends Equatable {
  const WalletState({
    this.wallets = const [],
    this.balances = const {},
    this.lastUsedId,
  });

  final List<Wallet> wallets;

  /// By wallet id, in cents.
  final Map<int, int> balances;

  /// The wallet to offer first; null before any is loaded.
  final int? lastUsedId;

  /// The wallet to select for [transaction], or for a new one when null.
  int? idFor(Transaction? transaction) {
    if (transaction == null) return lastUsedId;
    final id = transaction.walletId;
    return balances.containsKey(id) ? id : wallets.firstOrNull?.id;
  }

  @override
  List<Object?> get props => [wallets, balances, lastUsedId];
}
