import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/domain/finance/goal/savings_goal_contribution.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/form/amount_field.dart';
import 'package:agenda/presentation/finance/widgets/form/date_pills.dart';
import 'package:agenda/presentation/finance/widgets/form/finance_sheet.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';

/// Pops with a contribution to a goal; the caller saves it once the sheet has
/// closed.
///
/// The controllers live here, not in the caller: disposed there, they were
/// gone while the sheet was still closing.
class AddContributionSheet extends StatefulWidget {
  const AddContributionSheet({super.key});

  @override
  State<AddContributionSheet> createState() => _AddContributionSheetState();
}

class _AddContributionSheetState extends State<AddContributionSheet> {
  final _amount = TextEditingController();
  final _note = TextEditingController();
  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  void _submit() {
    final note = _note.text.trim();
    Navigator.of(context).pop(
      SavingsGoalContribution(
        amountCents: parseAmountCentsOrNull(_amount.text)!,
        date: _date,
        note: note.isEmpty ? null : note,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FinanceSheet(
      title: l10n.addContribution,
      actionLabel: l10n.addContribution,
      onSubmit: _submit,
      children: [
        AmountField(controller: _amount, autofocus: true),
        FormInput(controller: _note, label: l10n.fieldNote),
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
      ],
    );
  }
}
