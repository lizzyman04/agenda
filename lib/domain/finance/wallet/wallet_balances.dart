import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';

/// The balance of each active wallet, by id. Together they make the balance
/// of [transactions].
///
/// Whatever names no wallet, a deleted one or one that does not exist counts
/// in the default wallet, so no money is ever lost from sight.
Map<int, int> walletBalances(
  List<Wallet> wallets,
  List<Transaction> transactions,
) {
  final balances = {
    for (final wallet in wallets)
      if (wallet.deletedAt == null) wallet.id: 0,
  };
  final fallback = wallets.where((w) => w.isDefault).firstOrNull?.id;
  if (fallback == null) return balances;
  void add(int? id, int cents) {
    final wallet = balances.containsKey(id) ? id! : fallback;
    balances[wallet] = (balances[wallet] ?? 0) + cents;
  }

  for (final tx in transactions) {
    if (tx.deletedAt != null) continue;
    final income = tx.type == TransactionType.income;
    add(tx.walletId, income ? tx.amountCents : -tx.amountCents);
  }
  for (final wallet in wallets) {
    for (final transfer in wallet.transfers) {
      add(wallet.id, -transfer.amountCents);
      add(transfer.toWalletId, transfer.amountCents);
    }
  }
  return balances;
}
