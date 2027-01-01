import 'dart:async';

import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/wallets/wallet_actions.dart';
import 'package:agenda/presentation/finance/wallets/wallet_operations.dart';
import 'package:agenda/presentation/finance/wallets/widgets/operation_buttons.dart';
import 'package:agenda/presentation/finance/wallets/widgets/operation_sheet.dart';
import 'package:agenda/presentation/finance/wallets/widgets/wallet_strip.dart';
import 'package:agenda/presentation/finance/widgets/finance_list.dart';
import 'package:agenda/presentation/finance/widgets/money_row.dart';
import 'package:agenda/presentation/finance/widgets/summary_hero.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// All the money, the wallets it is in and what each holds. A tap deposits,
/// withdraws or transfers; the pencil renames or deletes the wallet.
class WalletListScreen extends StatefulWidget {
  const WalletListScreen({super.key});

  @override
  State<WalletListScreen> createState() => _WalletListScreenState();
}

class _WalletListScreenState extends State<WalletListScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(context.read<WalletCubit>().start());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final state = context.watch<WalletCubit>().state;
    final several = state.wallets.length > 1;
    String money(int cents) => shownAmount(context, cents, locale);
    return FinanceList(
      addLabel: l10n.walletNew,
      onAdd: () => unawaited(editWallet(context)),
      children: [
        SummaryHero(
          label: l10n.walletsTotal,
          amount: money(state.balances.values.fold(0, (sum, c) => sum + c)),
        ),
        DetailCard(
          children: [
            for (final wallet in state.wallets)
              MoneyRow(
                stacked: true,
                leading: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Icon(Icons.account_balance_wallet_outlined),
                ),
                title: walletName(l10n, wallet),
                amount: money(state.balances[wallet.id] ?? 0),
                onTap: () => unawaited(operateWallet(context, wallet.id)),
                trailing: IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  tooltip: l10n.walletEdit,
                  onPressed: () => unawaited(editWallet(context, wallet)),
                ),
              ),
          ],
        ),
        if (state.lastUsedId case final wallet?) ...[
          const SizedBox(height: 12),
          OperationButtons(
            operations: [
              for (final operation in WalletOperation.values)
                if (several || operation != WalletOperation.transfer) operation,
            ],
            onSelected:
                (operation) =>
                    unawaited(operateWallet(context, wallet, operation)),
          ),
        ],
      ],
    );
  }
}

/// Opens the sheet that moves money.
class MoveMoneyButton extends StatelessWidget {
  const MoveMoneyButton({super.key});

  @override
  Widget build(BuildContext context) => FilledButton.tonalIcon(
    onPressed: () => unawaited(moveMoney(context)),
    icon: const Icon(Icons.swap_horiz),
    label: Text(AppLocalizations.of(context).moveMoney),
  );
}
