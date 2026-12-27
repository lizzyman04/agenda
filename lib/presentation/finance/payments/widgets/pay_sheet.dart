import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/form/amount_field.dart';
import 'package:agenda/presentation/finance/widgets/form/category_strip.dart';
import 'package:agenda/presentation/finance/widgets/form/date_pills.dart';
import 'package:agenda/presentation/finance/widgets/form/finance_sheet.dart';
import 'package:flutter/material.dart';

/// Pops with a [PaymentEntry]; the caller saves it once the sheet has closed.
class PaySheet extends StatefulWidget {
  const PaySheet({
    required this.title,
    required this.actionLabel,
    required this.amountCents,
    required this.type,
    required this.categories,
    this.categoryId,
    super.key,
  });

  final String title;
  final String actionLabel;

  /// What is left to pay, offered as the amount.
  final int amountCents;

  /// The kind of transaction it can create.
  final TransactionType type;

  /// Those of [type]. Without any, no transaction is offered.
  final List<TransactionCategory> categories;
  final int? categoryId;

  @override
  State<PaySheet> createState() => _PaySheetState();
}

class _PaySheetState extends State<PaySheet> {
  late final _amount = TextEditingController(
    text: formatCentsForInput(widget.amountCents),
  );
  late int? _categoryId = widget.categoryId;
  late bool _book = widget.categories.isNotEmpty;
  DateTime _date = dayFromToday();

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _submit() => Navigator.of(context).pop<PaymentEntry>((
    amountCents: parseAmountCentsOrNull(_amount.text)!,
    date: _date,
    categoryId: _book ? _categoryId : null,
  ));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FinanceSheet(
      title: widget.title,
      actionLabel: widget.actionLabel,
      onSubmit: _submit,
      children: [
        AmountField(controller: _amount),
        DatePills(
          heading: l10n.fieldDate,
          presets: [
            (dayFromToday(), l10n.dueToday),
            (dayFromToday(days: -1), l10n.dayYesterday),
          ],
          date: _date,
          first: DateTime(2020),
          last: DateTime.now(),
          onChanged: (date) => setState(() => _date = date),
        ),
        if (widget.categories.isNotEmpty)
          SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 8),
            title: Text(
              widget.type == TransactionType.expense
                  ? l10n.paymentAddExpense
                  : l10n.paymentAddIncome,
            ),
            value: _book,
            onChanged: (value) => setState(() => _book = value),
          ),
        if (_book)
          CategoryStrip(
            categories: widget.categories,
            selectedId: _categoryId,
            onSelected: (id) => setState(() => _categoryId = id),
          ),
      ],
    );
  }
}
