import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/money_row.dart';
import 'package:agenda/presentation/finance/widgets/recurring/cycle_name.dart';
import 'package:agenda/presentation/finance/widgets/swipe_to_delete.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// One recurring payment: the switch pauses it, a tap opens it and a swipe
/// deletes.
///
/// A paused one is dimmed and says so. Its switch is not dimmed: it is the
/// only control that resumes the payment.
class RecurringPaymentCard extends StatelessWidget {
  const RecurringPaymentCard({
    required this.payment,
    required this.locale,
    required this.onTap,
    required this.onToggleActive,
    required this.onDelete,
    super.key,
  });

  final RecurringPayment payment;
  final Locale locale;
  final VoidCallback onTap;
  final VoidCallback onToggleActive;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final paused = !payment.isActive;
    final cycle = cycleName(l10n, payment.cycle);
    final today = DateUtils.dateOnly(DateTime.now());
    final late = !paused && payment.nextDueDate.isBefore(today);
    return SwipeToDelete(
      id: 'recurring-${payment.id}',
      onDelete: onDelete,
      child: Row(
        children: [
          Expanded(
            child: Opacity(
              key: Key('recurring-dim-${payment.id}'),
              opacity: paused ? 0.65 : 1,
              child: MoneyRow(
                title: payment.title,
                subtitle:
                    paused
                        ? '${l10n.recurringPaused} · $cycle'
                        : l10n.nextDueOn(
                          cycle,
                          DateFormat.yMMMd(
                            l10n.localeName,
                          ).format(payment.nextDueDate),
                        ),
                subtitleColor: late ? AgendaColors.of(context).bad : null,
                amountColor:
                    payment.isIncome ? AgendaColors.of(context).ok : null,
                amount: shownAmount(context, payment.amountCents, locale),
                onTap: onTap,
              ),
            ),
          ),
          Semantics(
            label: '${payment.title}, ${l10n.recurringActive}',
            child: Switch(
              value: payment.isActive,
              onChanged: (_) => onToggleActive(),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
    );
  }
}
