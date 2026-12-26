import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/form/amount_field.dart';
import 'package:agenda/presentation/finance/widgets/form/finance_sheet.dart';
import 'package:flutter/material.dart';

/// Pops with the limit of a category, in cents; the caller saves it once the
/// sheet has closed.
///
/// The controller lives here, not in the caller: disposed there, it was gone
/// while the sheet was still closing.
class BudgetLimitSheet extends StatefulWidget {
  const BudgetLimitSheet({
    required this.categoryName,
    required this.existingLimitCents,
    super.key,
  });

  final String categoryName;

  /// Zero when there is no limit yet.
  final int existingLimitCents;

  @override
  State<BudgetLimitSheet> createState() => _BudgetLimitSheetState();
}

class _BudgetLimitSheetState extends State<BudgetLimitSheet> {
  late final _limit = TextEditingController(
    text: formatCentsForInput(widget.existingLimitCents),
  );

  @override
  void dispose() {
    _limit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FinanceSheet(
    title: widget.categoryName,
    actionLabel: AppLocalizations.of(context).setBudgetLimit,
    onSubmit:
        () => Navigator.of(context).pop(parseAmountCentsOrNull(_limit.text)),
    children: [AmountField(controller: _limit, autofocus: true)],
  );
}
