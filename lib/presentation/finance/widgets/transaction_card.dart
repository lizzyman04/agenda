import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/presentation/finance/widgets/money_row.dart';
import 'package:agenda/presentation/finance/widgets/swipe_to_delete.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// One transaction in the list of its day: the note with the category below,
/// or only the category.
class TransactionCard extends StatelessWidget {
  const TransactionCard({
    required this.transaction,
    required this.onDelete,
    required this.onTap,
    required this.categoryName,
    required this.locale,
    super.key,
  });

  final Transaction transaction;
  final VoidCallback onDelete;
  final VoidCallback onTap;
  final String categoryName;
  final Locale locale;

  @override
  Widget build(BuildContext context) {
    final colors = AgendaColors.of(context);
    final income = transaction.type == TransactionType.income;
    final note = transaction.note?.trim() ?? '';
    final amount = shownAmount(context, transaction.amountCents, locale);
    return SwipeToDelete(
      id: 'tx-${transaction.id}',
      onDelete: onDelete,
      child: MoneyRow(
        title: note.isEmpty ? categoryName : note,
        subtitle: note.isEmpty ? null : categoryName,
        amount: income ? '+$amount' : '−$amount',
        amountColor: income ? colors.ok : colors.bad,
        onTap: onTap,
      ),
    );
  }
}
