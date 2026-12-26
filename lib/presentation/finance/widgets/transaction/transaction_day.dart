import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/transaction_form_logic.dart';
import 'package:agenda/presentation/finance/widgets/transaction_card.dart';
import 'package:agenda/presentation/tasks/widgets/detail/detail_row.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The transactions of one day, under its name.
class TransactionDay extends StatelessWidget {
  const TransactionDay({
    required this.day,
    required this.transactions,
    required this.categories,
    required this.onDelete,
    required this.onOpen,
    super.key,
  });

  final DateTime day;
  final List<Transaction> transactions;

  /// By id.
  final Map<int, TransactionCategory> categories;
  final ValueChanged<Transaction> onDelete;
  final ValueChanged<Transaction> onOpen;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TaskGroupTitle(_dayName(AppLocalizations.of(context))),
        DetailCard(
          children: [
            for (final tx in transactions)
              TransactionCard(
                transaction: tx,
                // The id says which category is missing.
                categoryName: resolveCategoryDisplay(
                  categories[tx.categoryId],
                  preferEnglish: locale.languageCode == 'en',
                  fallback: '#${tx.categoryId}',
                ),
                locale: locale,
                onDelete: () => onDelete(tx),
                onTap: () => onOpen(tx),
              ),
          ],
        ),
      ],
    );
  }

  String _dayName(AppLocalizations l10n) {
    final now = DateTime.now();
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    if (DateUtils.isSameDay(day, now)) return l10n.navToday;
    if (DateUtils.isSameDay(day, yesterday)) return l10n.dayYesterday;
    final format =
        day.year == now.year
            ? DateFormat.MMMMd(l10n.localeName)
            : DateFormat.yMMMMd(l10n.localeName);
    return format.format(day);
  }
}
