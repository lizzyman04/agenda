import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/wallets/widgets/entry_sheet.dart';
import 'package:agenda/presentation/finance/wallets/widgets/move_answer.dart';
import 'package:agenda/presentation/finance/wallets/widgets/move_sheet.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:flutter/material.dart';

/// What can be done inside a wallet.
enum WalletOperation { deposit, withdraw, transfer }

/// What [operation] is called.
String operationName(AppLocalizations l10n, WalletOperation operation) =>
    switch (operation) {
      WalletOperation.deposit => l10n.walletDeposit,
      WalletOperation.withdraw => l10n.walletWithdraw,
      WalletOperation.transfer => l10n.walletTransfer,
    };

/// Switches between the operations of a wallet. Pops with an [EntryAnswer]
/// or, for a transfer, with a [MoveAnswer].
class OperationSheet extends StatefulWidget {
  const OperationSheet({
    required this.walletId,
    required this.operation,
    required this.choices,
    required this.targets,
    super.key,
  });

  final int walletId;

  /// The one selected first.
  final WalletOperation operation;
  final EntryChoices choices;

  /// The wallets a transfer can go to. Without any, none is offered.
  final List<MoveTarget> targets;

  @override
  State<OperationSheet> createState() => _OperationSheetState();
}

class _OperationSheetState extends State<OperationSheet> {
  late WalletOperation _operation = widget.operation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final header = ViewSwitcher<WalletOperation>(
      options: {
        for (final operation in WalletOperation.values)
          if (operation != WalletOperation.transfer ||
              widget.targets.isNotEmpty)
            operation: operationName(l10n, operation),
      },
      selected: _operation,
      onSelected: (operation) => setState(() => _operation = operation),
    );
    if (_operation == WalletOperation.transfer) {
      return MoveSheet(
        fromId: widget.walletId,
        targets: {MoveKind.wallet: widget.targets},
        header: header,
      );
    }
    return EntrySheet(
      type:
          _operation == WalletOperation.deposit
              ? TransactionType.income
              : TransactionType.expense,
      walletId: widget.walletId,
      choices: widget.choices,
      header: header,
    );
  }
}
