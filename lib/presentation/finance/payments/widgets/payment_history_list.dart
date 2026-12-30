import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/finance/payment/payment_period.dart';
import 'package:agenda/domain/finance/payment/payment_record.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/money_row.dart';
import 'package:agenda/presentation/finance/widgets/swipe_to_delete.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The payments made, newest first, each saying whether it was on time. A
/// swipe takes one back. Empty without any.
class PaymentHistoryList extends StatelessWidget {
  const PaymentHistoryList({
    required this.payments,
    required this.onRemove,
    this.isRecurring = false,
    super.key,
  });

  /// Oldest first, as stored.
  final List<PaymentRecord> payments;

  /// Called with the position in [payments].
  final ValueChanged<int> onRemove;

  /// Says how much each time changed, and what was left out.
  final bool isRecurring;

  String _timing(AppLocalizations l10n, PaymentRecord p) =>
      p.daysLate > 0
          ? l10n.paymentDaysLate(p.daysLate)
          : p.daysLate < 0 && isRecurring
          ? l10n.paymentDaysEarly(-p.daysLate)
          : l10n.paymentOnTime;

  /// Said once per due date, on its last payment.
  Iterable<String> _outcome(
    AppLocalizations l10n,
    PaymentPeriod period,
    String Function(int cents) money,
  ) sync* {
    final left = (period.records.last.expectedCents ?? 0) - period.paidCents;
    if (period.isOpen && left > 0) yield l10n.restLeft(money(left));
    if (period.forgivenCents case final cents when cents > 0) {
      yield l10n.restForgivenAmount(money(cents));
    }
    final change = period.changeCents ?? 0;
    if (change > 0) yield l10n.changeUp(money(change));
    if (change < 0) yield l10n.changeDown(money(-change));
  }

  @override
  Widget build(BuildContext context) {
    if (payments.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final colors = AgendaColors.of(context);
    String money(int cents) => shownAmount(context, cents, locale);
    final last = {
      if (isRecurring)
        for (final period in paymentPeriods(payments))
          period.records.last: period,
    };
    // One typed late can be older than those before it.
    final newest = payments.indexed.toList().reversed.toList();
    mergeSort(newest, compare: (a, b) => b.$2.date.compareTo(a.$2.date));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TaskGroupTitle(l10n.paymentHistory),
        DetailCard(
          children: [
            for (final (i, p) in newest)
              SwipeToDelete(
                id: 'payment-$i',
                onDelete: () => onRemove(i),
                child: MoneyRow(
                  title: DateFormat.yMMMd(l10n.localeName).format(p.date),
                  subtitle: [
                    _timing(l10n, p),
                    if (last[p] case final period?)
                      ..._outcome(l10n, period, money),
                  ].join(' · '),
                  subtitleColor: p.daysLate > 0 ? colors.warn : colors.ok,
                  amount: money(p.amountCents),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
