import 'package:agenda/config/theme/agenda_colors.dart';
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
    super.key,
  });

  /// Oldest first, as stored.
  final List<PaymentRecord> payments;

  /// Called with the position in [payments].
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    if (payments.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final colors = AgendaColors.of(context);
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
                  subtitle:
                      p.daysLate > 0
                          ? l10n.paymentDaysLate(p.daysLate)
                          : l10n.paymentOnTime,
                  subtitleColor: p.daysLate > 0 ? colors.warn : colors.ok,
                  amount: shownAmount(context, p.amountCents, locale),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
