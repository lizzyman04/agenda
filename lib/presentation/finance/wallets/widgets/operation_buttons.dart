import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/wallets/widgets/operation_sheet.dart';
import 'package:flutter/material.dart';

/// The operations of a wallet side by side, each an icon over its name.
class OperationButtons extends StatelessWidget {
  const OperationButtons({
    required this.operations,
    required this.onSelected,
    super.key,
  });

  final List<WalletOperation> operations;
  final ValueChanged<WalletOperation> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      spacing: 8,
      children: [
        for (final operation in operations)
          Expanded(
            child: FilledButton(
              onPressed: () => onSelected(operation),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 12,
                ),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  spacing: 4,
                  children: [
                    Icon(switch (operation) {
                      WalletOperation.deposit => Icons.south_west,
                      WalletOperation.withdraw => Icons.north_east,
                      WalletOperation.transfer => Icons.swap_horiz,
                    }),
                    Text(operationName(l10n, operation)),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
