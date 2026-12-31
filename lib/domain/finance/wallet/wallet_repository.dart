import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';

/// Abstract repository interface for wallets. Never throws.
abstract class WalletRepository {
  /// Every wallet, deleted ones included: their transfers still count. The
  /// default wallet is created when there is none.
  AsyncResult<List<Wallet>> getWallets();

  /// Creates [wallet] when its id is 0, or else overwrites it.
  AsyncResult<Wallet> saveWallet(Wallet wallet);

  /// Fires whenever a wallet changes.
  Stream<void> watchChanges();
}
