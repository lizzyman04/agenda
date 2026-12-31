import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/wallets/widgets/wallet_strip.dart';
import 'package:agenda/presentation/finance/widgets/form/finance_sheet.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';

/// The name typed, or null to delete the wallet.
typedef WalletAnswer = ({String? name});

/// Names a wallet, a new one without [wallet]. Pops with a [WalletAnswer].
class WalletSheet extends StatefulWidget {
  const WalletSheet({this.wallet, super.key});

  final Wallet? wallet;

  @override
  State<WalletSheet> createState() => _WalletSheetState();
}

class _WalletSheetState extends State<WalletSheet> {
  final _name = TextEditingController();
  bool _filled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final wallet = widget.wallet;
    if (_filled || wallet == null) return;
    _filled = true;
    _name.text = walletName(AppLocalizations.of(context), wallet);
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _pop(String? name) =>
      Navigator.of(context).pop<WalletAnswer>((name: name));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final wallet = widget.wallet;
    return FinanceSheet(
      title: wallet == null ? l10n.walletNew : l10n.walletEdit,
      actionLabel: l10n.walletSave,
      onSubmit: () => _pop(_name.text.trim()),
      footer:
          wallet == null || wallet.isDefault
              ? null
              : TextButton(
                onPressed: () => _pop(null),
                child: Text(l10n.walletDelete),
              ),
      children: [
        FormInput(
          controller: _name,
          label: l10n.walletName,
          hint: l10n.walletHint,
          autofocus: true,
          validator: requiredText(l10n.walletNameRequired),
        ),
      ],
    );
  }
}
