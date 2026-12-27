import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_payments.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/money_row.dart';
import 'package:agenda/presentation/finance/widgets/swipe_to_delete.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// One debt: the check marks it as paid, a tap opens it and a swipe deletes.
class DebtCard extends StatelessWidget {
  const DebtCard({
    required this.debt,
    required this.locale,
    required this.onTap,
    required this.onTogglePaid,
    required this.onDelete,
    super.key,
  });

  final Debt debt;
  final Locale locale;
  final VoidCallback onTap;
  final VoidCallback onTogglePaid;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AgendaColors.of(context);
    final today = DateUtils.dateOnly(DateTime.now());
    final late = !debt.isPaid && debt.dueDate.isBefore(today);
    return SwipeToDelete(
      id: 'debt-${debt.id}',
      onDelete: onDelete,
      child: MoneyRow(
        leading: Checkbox(
          value: debt.isPaid,
          onChanged: (_) => onTogglePaid(),
          semanticLabel: l10n.debtMarkPaid(debt.title),
          shape: const CircleBorder(),
          activeColor: colors.fill,
          checkColor: colors.onFill,
        ),
        title: debt.title,
        subtitle: l10n.debtWhoUntil(
          debt.counterparty,
          DateFormat.yMMMd(l10n.localeName).format(debt.dueDate),
        ),
        subtitleColor: late ? colors.bad : null,
        amount: shownAmount(
          context,
          debt.isPaid ? debt.amountCents : debt.remainingCents,
          locale,
        ),
        onTap: onTap,
      ),
    );
  }
}
