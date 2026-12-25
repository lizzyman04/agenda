import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// The balance and the payment that is due, on one dark strip.
class MoneyStrip extends StatelessWidget {
  const MoneyStrip({
    required this.balanceCents,
    required this.due,
    required this.today,
    required this.onBalance,
    required this.onDue,
    super.key,
  });

  /// Null while the balance is not known; a dash shows instead.
  final int? balanceCents;

  /// Active payments due by [today], oldest first.
  final List<RecurringPayment> due;
  final DateTime today;
  final VoidCallback onBalance;
  final VoidCallback onDue;

  /// The payments of [all] that are active and due by [day], oldest first.
  static List<RecurringPayment> dueBy(
    DateTime day,
    List<RecurringPayment> all,
  ) {
    final next = DateTime(day.year, day.month, day.day + 1);
    return all
        .where((p) => p.isActive && p.nextDueDate.isBefore(next))
        .toList()
      ..sort((a, b) => a.nextDueDate.compareTo(b.nextDueDate));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final dark = cs.brightness == Brightness.dark;
    final ink = dark ? cs.onSurface : cs.onInverseSurface;
    final large = MediaQuery.textScalerOf(context).scale(10) > 14;
    final locale = Localizations.localeOf(context);
    String money(int cents) => shownAmount(context, cents, 'MT', locale);

    final balance = _Figure(
      label: l10n.currentBalance,
      value: balanceCents == null ? '–' : money(balanceCents!),
      color: ink,
      big: true,
      onTap: onBalance,
    );
    final first = due.firstOrNull;
    final start = DateTime(today.year, today.month, today.day);
    final late = first != null && first.nextDueDate.isBefore(start);
    final payment =
        first == null
            ? null
            : _Figure(
              label: [
                if (late)
                  l10n.todayPaymentLate(first.title)
                else
                  l10n.todayPaymentDue(first.title),
                if (due.length > 1) l10n.todayPaymentsMore(due.length - 1),
              ].join(' '),
              value: money(first.amountCents),
              color: AgendaColors.of(context).sun,
              end: !large,
              onTap: onDue,
            );
    return Material(
      color: dark ? cs.surfaceContainerHighest : cs.inverseSurface,
      borderRadius: BorderRadius.circular(26),
      clipBehavior: Clip.antiAlias,
      child:
          large
              ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [balance, if (payment != null) payment],
              )
              : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(child: balance),
                  if (payment != null) Flexible(child: payment),
                ],
              ),
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure({
    required this.label,
    required this.value,
    required this.color,
    required this.onTap,
    this.big = false,
    this.end = false,
  });

  final String label;
  final String value;
  final Color color;
  final VoidCallback onTap;
  final bool big;
  final bool end;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Column(
          crossAxisAlignment:
              end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              label,
              textAlign: end ? TextAlign.end : TextAlign.start,
              style: text.labelMedium?.copyWith(color: color),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: agendaNumbers(
                  (big ? text.titleLarge! : text.titleSmall!).copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
