import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// What is still to pay and to receive, on two blocks.
class DebtTotals extends StatelessWidget {
  const DebtTotals({
    required this.toPayCents,
    required this.toReceiveCents,
    super.key,
  });

  final int toPayCents;
  final int toReceiveCents;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AgendaColors.of(context);
    final pay = _Total(l10n.toPay, toPayCents, colors.coral);
    final receive = _Total(l10n.toReceive, toReceiveCents, colors.mint);
    if (MediaQuery.textScalerOf(context).scale(10) > 14) {
      return Column(spacing: 8, children: [pay, receive]);
    }
    return Row(
      spacing: 8,
      children: [Expanded(child: pay), Expanded(child: receive)],
    );
  }
}

class _Total extends StatelessWidget {
  const _Total(this.label, this.cents, this.color);

  final String label;
  final int cents;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final ink = AgendaColors.of(context).onBlock;
    final locale = Localizations.localeOf(context);
    return MergeSemantics(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AgendaRadii.block),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 18,
          children: [
            Text(label, style: text.bodyLarge?.copyWith(color: ink)),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                shownAmount(context, cents, locale),
                style: agendaNumbers(
                  text.titleLarge!.copyWith(color: ink),
                ).copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
