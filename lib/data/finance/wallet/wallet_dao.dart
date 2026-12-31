import 'package:agenda/data/database/isar_service.dart';
import 'package:agenda/data/finance/wallet/wallet_model.dart';
import 'package:isar_community/isar.dart';

/// Raw Isar access for [WalletModel].
class WalletDao {
  const WalletDao(this._isarService);

  final IsarService _isarService;

  IsarCollection<WalletModel> get _collection =>
      _isarService.db.collection<WalletModel>();

  /// Every wallet, uncapped and with the deleted ones: balances are summed
  /// from it. Creates the default wallet first when there is none.
  Future<List<WalletModel>> findAll() async {
    final all = await _collection.where().findAll();
    if (all.any((w) => w.isDefault)) return all;
    await _isarService.db.writeTxn(() async {
      // Another read may have created it meanwhile.
      if (await _collection.filter().isDefaultEqualTo(true).count() > 0) return;
      final now = DateTime.now();
      await _collection.put(
        WalletModel()
          ..name = ''
          ..isDefault = true
          ..createdAt = now
          ..updatedAt = now,
      );
    });
    return _collection.where().findAll();
  }

  Future<int> save(WalletModel model) =>
      _isarService.db.writeTxn(() => _collection.put(model));

  Stream<void> watchLazy() => _collection.watchLazy();
}
