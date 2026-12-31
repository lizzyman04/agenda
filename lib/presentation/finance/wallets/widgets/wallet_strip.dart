import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// What to call [wallet]; the default one has a name before the user gives it
/// one.
String walletName(AppLocalizations l10n, Wallet wallet) =>
    wallet.name.isEmpty ? l10n.walletDefault : wallet.name;

/// The wallets as pills under a heading. Nothing until they are loaded.
class WalletStrip extends StatelessWidget {
  const WalletStrip({
    required this.selectedId,
    required this.onSelected,
    this.heading,
    this.outsideLabel,
    super.key,
  });

  /// Null selects [outsideLabel] when there is one.
  final int? selectedId;
  final ValueChanged<int?> onSelected;

  /// "Wallet" when null.
  final String? heading;

  /// An extra choice for money that comes from no wallet.
  final String? outsideLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final wallets = context.watch<WalletCubit>().state.wallets;
    if (wallets.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FormHeading(heading ?? l10n.wallet),
        ChoicePills<int?>(
          options: [
            for (final wallet in wallets) (wallet.id, walletName(l10n, wallet)),
            if (outsideLabel case final label?) (null, label),
          ],
          selected: selectedId,
          onSelected: onSelected,
        ),
      ],
    );
  }
}
