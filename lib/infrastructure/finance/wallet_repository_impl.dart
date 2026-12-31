import 'package:agenda/core/failures/failure.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/data/finance/wallet/wallet_dao.dart';
import 'package:agenda/data/finance/wallet/wallet_mapper.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:agenda/domain/finance/wallet/wallet_repository.dart';
import 'package:injectable/injectable.dart';

/// Concrete implementation of [WalletRepository] over [WalletDao].
@LazySingleton(as: WalletRepository)
class WalletRepositoryImpl implements WalletRepository {
  const WalletRepositoryImpl(this._dao, this._mapper);

  final WalletDao _dao;
  final WalletMapper _mapper;

  @override
  AsyncResult<List<Wallet>> getWallets() async {
    try {
      return Success((await _dao.findAll()).map(_mapper.toDomain).toList());
    } on Object catch (e) {
      return Err(DatabaseFailure('getWallets failed: ${e.runtimeType}'));
    }
  }

  @override
  AsyncResult<Wallet> saveWallet(Wallet wallet) async {
    if (!wallet.isDefault && wallet.name.trim().isEmpty) {
      return const Err(ValidationFailure('name must not be empty'));
    }
    if (wallet.transfers.any((t) => t.amountCents <= 0)) {
      return const Err(
        ValidationFailure('amountCents must be greater than zero'),
      );
    }
    try {
      final model = _mapper.toModel(
        wallet.copyWith(name: wallet.name.trim(), updatedAt: DateTime.now()),
      );
      model.id = await _dao.save(model);
      return Success(_mapper.toDomain(model));
    } on Object catch (e) {
      return Err(DatabaseFailure('saveWallet failed: ${e.runtimeType}'));
    }
  }

  @override
  Stream<void> watchChanges() => _dao.watchLazy();
}
