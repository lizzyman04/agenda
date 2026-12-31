import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/form/amount_field.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';

/// The fee typed, 0 when there is none.
int feeCentsOf(TextEditingController fee) =>
    parseAmountCentsOrNull(fee.text) ?? 0;

/// The fee typed and the wallet that pays it, or null when there is none.
({int cents, int walletId})? feeOf(TextEditingController fee, int walletId) =>
    switch (feeCentsOf(fee)) {
      0 => null,
      final cents => (cents: cents, walletId: walletId),
    };

/// What moving money costs, which side pays it and what each side ends with.
class TransferFee extends StatelessWidget {
  const TransferFee({
    required this.amount,
    required this.fee,
    required this.from,
    required this.to,
    required this.onTarget,
    required this.onTargetChanged,
    super.key,
  });

  final TextEditingController amount;
  final TextEditingController fee;

  /// What each side is called.
  final String from;
  final String to;

  /// Whether the destination pays the fee.
  final bool onTarget;

  /// Null when only the origin can pay it.
  final ValueChanged<bool>? onTargetChanged;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([amount, fee]),
    builder: (context, _) {
      final l10n = AppLocalizations.of(context);
      final locale = Localizations.localeOf(context);
      final cents = parseAmountCentsOrNull(amount.text) ?? 0;
      final feeCents = feeCentsOf(fee);
      String money(int value) => shownAmount(context, value, locale);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AmountField(
            controller: fee,
            label: l10n.transferFee,
            validator:
                (_) =>
                    onTarget && feeCents >= cents && feeCents > 0
                        ? l10n.transferFeeTooHigh
                        : null,
          ),
          if (feeCents > 0) ...[
            if (onTargetChanged case final changed?) ...[
              FormHeading(l10n.transferFeeFrom),
              ChoicePills<bool>(
                options: [(false, from), (true, to)],
                selected: onTarget,
                onSelected: changed,
              ),
            ],
            if (cents > 0)
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 12, 8, 0),
                child: Text(
                  l10n.transferSummary(
                    from,
                    money(onTarget ? cents : cents + feeCents),
                    to,
                    money(onTarget ? cents - feeCents : cents),
                  ),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
          ],
        ],
      );
    },
  );
}
