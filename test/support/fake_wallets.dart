import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/application/finance/wallet/wallet_state.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';

class FakeWalletCubit extends MockCubit<WalletState> implements WalletCubit {}

Wallet testWallet(int id, String name, {bool isDefault = false}) => Wallet(
  id: id,
  name: name,
  isDefault: isDefault,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

/// The default wallet and M-Pesa, the last one used.
final twoWallets = WalletState(
  wallets: [testWallet(1, '', isDefault: true), testWallet(2, 'M-Pesa')],
  balances: const {1: 50000, 2: 120000},
  lastUsedId: 2,
);

/// Without wallets by default: what a page shows before they load.
FakeWalletCubit fakeWallets([WalletState state = const WalletState()]) {
  final cubit = FakeWalletCubit();
  when(() => cubit.state).thenReturn(state);
  when(cubit.start).thenAnswer((_) async {});
  when(() => cubit.markUsed(any())).thenAnswer((_) async {});
  return cubit;
}

BlocProvider<WalletCubit> walletsProvider([
  WalletState state = const WalletState(),
]) => BlocProvider<WalletCubit>.value(value: fakeWallets(state));
