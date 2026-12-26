import 'package:agenda/application/finance/debt/debt_cubit.dart';
import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_direction.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/debt_form_logic.dart';
import 'package:agenda/presentation/finance/widgets/form/amount_field.dart';
import 'package:agenda/presentation/finance/widgets/form/date_pills.dart';
import 'package:agenda/presentation/finance/widgets/form/finance_form_page.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Creates or edits a debt.
class DebtFormScreen extends StatefulWidget {
  const DebtFormScreen({super.key, this.debt});

  final Debt? debt;

  @override
  State<DebtFormScreen> createState() => _DebtFormScreenState();
}

class _DebtFormScreenState extends State<DebtFormScreen> {
  late final TextEditingController _title;
  late final TextEditingController _amount;
  late final TextEditingController _counterparty;
  late DebtDirection _direction;
  late DateTime _dueDate;

  @override
  void initState() {
    super.initState();
    final debt = widget.debt;
    _title = TextEditingController(text: debt?.title);
    _amount = TextEditingController(
      text: formatCentsForInput(debt?.amountCents ?? 0),
    );
    _counterparty = TextEditingController(text: debt?.counterparty);
    _direction = debt?.direction ?? DebtDirection.toPay;
    _dueDate = debt?.dueDate ?? dayFromToday(days: 30);
  }

  @override
  void dispose() {
    _title.dispose();
    _amount.dispose();
    _counterparty.dispose();
    super.dispose();
  }

  Future<bool> _save() {
    final original = widget.debt;
    final cubit = context.read<DebtCubit>();
    final debt = buildDebtToSave(
      isEditing: original != null,
      original: original,
      title: _title.text.trim(),
      amountCents: parseAmountCentsOrNull(_amount.text)!,
      direction: _direction,
      counterparty: _counterparty.text.trim(),
      dueDate: _dueDate,
      now: DateTime.now(),
    );
    return original == null ? cubit.createDebt(debt) : cubit.updateDebt(debt);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FinanceFormPage(
      title: widget.debt == null ? l10n.newDebt : l10n.editDebt,
      saveLabel: l10n.saveDebt,
      onSave: _save,
      children: [
        ViewSwitcher<DebtDirection>(
          options: {
            DebtDirection.toPay: l10n.toPay,
            DebtDirection.toReceive: l10n.toReceive,
          },
          selected: _direction,
          onSelected: (value) => setState(() => _direction = value),
        ),
        const SizedBox(height: 12),
        FormInput(
          controller: _title,
          label: l10n.fieldTitle,
          autofocus: widget.debt == null,
          validator: requiredText(l10n.errorTitleRequired),
        ),
        const SizedBox(height: 12),
        AmountField(controller: _amount),
        const SizedBox(height: 12),
        FormInput(
          controller: _counterparty,
          label: l10n.fieldCounterparty,
          validator: requiredText(l10n.errorCounterpartyRequired),
        ),
        DatePills(
          heading: l10n.fieldDueDate,
          presets: comingDays(l10n),
          date: _dueDate,
          first: DateTime(2020),
          last: DateTime(2100),
          onChanged: (date) => setState(() => _dueDate = date),
        ),
      ],
    );
  }
}
