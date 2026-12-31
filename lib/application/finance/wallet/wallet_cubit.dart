import 'dart:async';

import 'package:agenda/application/finance/wallet/wallet_state.dart';
import 'package:agenda/core/constants/storage_keys.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_repository.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:agenda/domain/finance/wallet/wallet_balances.dart';
import 'package:agenda/domain/finance/wallet/wallet_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Owns the wallets and their balances; reloads when a wallet or a
/// transaction changes.
@injectable
class WalletCubit extends Cubit<WalletState> {
  WalletCubit(this._wallets, this._transactions, this._prefs)
    : super(const WalletState());

  final WalletRepository _wallets;
  final TransactionRepository _transactions;
  final SharedPreferences _prefs;
  final List<StreamSubscription<void>> _watchSubs = [];

  /// Loads the wallets. Calling it again only reloads.
  Future<void> start() async {
    if (_watchSubs.isEmpty) {
      for (final changes in [
        _wallets.watchChanges(),
        _transactions.watchChanges(),
      ]) {
        _watchSubs.add(changes.listen((_) => unawaited(_reload())));
      }
    }
    await _reload();
  }

  Future<bool> create(String name) {
    final now = DateTime.now();
    return _save(Wallet(id: 0, name: name, createdAt: now, updatedAt: now));
  }

  Future<bool> rename(Wallet wallet, String name) =>
      _save(wallet.copyWith(name: name));

  /// Its money counts in the default wallet from then on.
  Future<bool> delete(Wallet wallet) async =>
      !wallet.isDefault &&
      await _save(wallet.copyWith(deletedAt: DateTime.now()));

  /// Remembers [id] as the wallet to offer first.
  Future<void> markUsed(int? id) async {
    if (id == null || id == state.lastUsedId) return;
    await _prefs.setInt(StorageKeys.lastWalletId, id);
    await _reload();
  }

  Future<bool> _save(Wallet wallet) async {
    final saved = await _wallets.saveWallet(wallet) is Success<Wallet>;
    if (saved) await _reload();
    return saved;
  }

  Future<void> _reload() async {
    final wallets = await _wallets.getWallets();
    final transactions = await _transactions.getAllTransactionsForAggregates();
    if (isClosed) return;
    if (wallets is! Success<List<Wallet>> ||
        transactions is! Success<List<Transaction>>) {
      return;
    }
    final active =
        wallets.value.where((w) => w.deletedAt == null).toList()
          ..sort((a, b) => a.isDefault == b.isDefault
              ? a.id.compareTo(b.id)
              : (a.isDefault ? -1 : 1));
    final last = _prefs.getInt(StorageKeys.lastWalletId);
    emit(
      WalletState(
        wallets: active,
        balances: walletBalances(wallets.value, transactions.value),
        lastUsedId:
            active.any((w) => w.id == last) ? last : active.firstOrNull?.id,
      ),
    );
  }

  @override
  Future<void> close() async {
    for (final sub in _watchSubs) {
      await sub.cancel();
    }
    return super.close();
  }
}
