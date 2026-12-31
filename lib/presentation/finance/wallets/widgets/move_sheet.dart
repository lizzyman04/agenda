import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/wallets/widgets/transfer_fee.dart';
import 'package:agenda/presentation/finance/wallets/widgets/wallet_strip.dart';
import 'package:agenda/presentation/finance/widgets/form/amount_field.dart';
import 'package:agenda/presentation/finance/widgets/form/finance_sheet.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Where money can go.
enum MoveKind { goal, bill, wallet }

/// One place money can go; [amountCents] is offered as the amount.
typedef MoveTarget = ({int id, String title, int? amountCents});

/// What the user chose.
typedef MoveAnswer =
    ({
      int fromId,
      int amountCents,
      MoveKind kind,
      int toId,
      ({int cents, int walletId})? fee,
    });

/// Asks for a wallet, an amount and where it goes. Pops with a [MoveAnswer].
class MoveSheet extends StatefulWidget {
  const MoveSheet({required this.fromId, required this.targets, super.key});

  /// The wallet offered first.
  final int fromId;

  /// Only the kinds with somewhere to go; at least one target in all.
  final Map<MoveKind, List<MoveTarget>> targets;

  @override
  State<MoveSheet> createState() => _MoveSheetState();
}

class _MoveSheetState extends State<MoveSheet> {
  final _amount = TextEditingController();
  final _fee = TextEditingController();
  bool _feeOnTarget = false;
  late int _fromId = widget.fromId;
  late MoveKind _kind = _kinds.first;
  int? _toId;

  /// Money cannot move into the wallet it comes from.
  List<MoveTarget> _open(MoveKind kind) => [
    for (final target in widget.targets[kind] ?? const <MoveTarget>[])
      if (kind != MoveKind.wallet || target.id != _fromId) target,
  ];

  List<MoveKind> get _kinds => [
    for (final kind in MoveKind.values)
      if (_open(kind).isNotEmpty) kind,
  ];

  MoveTarget get _target {
    final open = _open(_kind);
    return open.where((t) => t.id == _toId).firstOrNull ?? open.first;
  }

  @override
  void initState() {
    super.initState();
    _offerAmount();
  }

  @override
  void dispose() {
    _amount.dispose();
    _fee.dispose();
    super.dispose();
  }

  void _offerAmount() {
    if (_target.amountCents case final cents?) {
      _amount.text = formatCentsForInput(cents);
    }
  }

  void _choose(VoidCallback change) => setState(() {
    change();
    _offerAmount();
  });

  /// A goal and a bill receive the whole amount.
  bool get _targetPays => _feeOnTarget && _kind == MoveKind.wallet;

  void _submit() => Navigator.of(context).pop<MoveAnswer>((
    fromId: _fromId,
    amountCents: parseAmountCentsOrNull(_amount.text)!,
    kind: _kind,
    toId: _target.id,
    fee: feeOf(_fee, _targetPays ? _target.id : _fromId),
  ));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final names = {
      MoveKind.goal: l10n.moveGoal,
      MoveKind.bill: l10n.moveBill,
      MoveKind.wallet: l10n.wallet,
    };
    final wallets = context.watch<WalletCubit>().state.wallets;
    final from = walletName(l10n, wallets.firstWhere((w) => w.id == _fromId));
    final transfer = _kinds.length == 1 && _kind == MoveKind.wallet;
    return FinanceSheet(
      title: transfer ? l10n.walletTransfer : l10n.moveMoney,
      actionLabel: transfer ? l10n.walletTransfer : l10n.moveAction,
      onSubmit: _submit,
      children: [
        AmountField(controller: _amount, autofocus: true),
        WalletStrip(
          heading: l10n.moveFrom,
          selectedId: _fromId,
          onSelected: (id) => setState(() => _fromId = id!),
        ),
        FormHeading(l10n.moveTo),
        if (_kinds.length > 1)
          ViewSwitcher<MoveKind>(
            options: {for (final kind in _kinds) kind: names[kind]!},
            selected: _kind,
            onSelected: (kind) => _choose(() => _kind = kind),
          ),
        ChoicePills<int>(
          options: [for (final t in _open(_kind)) (t.id, t.title)],
          selected: _target.id,
          onSelected: (id) => _choose(() => _toId = id),
        ),
        TransferFee(
          amount: _amount,
          fee: _fee,
          from: from,
          to: _target.title,
          onTarget: _targetPays,
          onTargetChanged:
              _kind == MoveKind.wallet
                  ? (value) => setState(() => _feeOnTarget = value)
                  : null,
        ),
      ],
    );
  }
}
