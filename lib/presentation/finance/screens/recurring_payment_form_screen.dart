import 'dart:async';

import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/recurring_payment_form_logic.dart';
import 'package:agenda/presentation/finance/widgets/form/amount_field.dart';
import 'package:agenda/presentation/finance/widgets/form/category_strip.dart';
import 'package:agenda/presentation/finance/widgets/form/date_pills.dart';
import 'package:agenda/presentation/finance/widgets/form/finance_form_page.dart';
import 'package:agenda/presentation/finance/widgets/recurring/cycle_name.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Creates or edits a recurring bill or income.
class RecurringPaymentFormScreen extends StatefulWidget {
  const RecurringPaymentFormScreen({super.key, this.payment});

  final RecurringPayment? payment;

  @override
  State<RecurringPaymentFormScreen> createState() =>
      _RecurringPaymentFormScreenState();
}

class _RecurringPaymentFormScreenState
    extends State<RecurringPaymentFormScreen> {
  late final TextEditingController _title;
  late final TextEditingController _amount;
  late RecurringCycle _cycle;
  late DateTime _nextDueDate;
  late bool _isIncome;
  int? _categoryId;
  List<TransactionCategory> _categories = [];

  @override
  void initState() {
    super.initState();
    final payment = widget.payment;
    _title = TextEditingController(text: payment?.title);
    _amount = TextEditingController(
      text: formatCentsForInput(payment?.amountCents ?? 0),
    );
    _cycle = payment?.cycle ?? RecurringCycle.monthly;
    _nextDueDate = payment?.nextDueDate ?? dayFromToday(days: 30);
    _isIncome = payment?.isIncome ?? false;
    _categoryId = payment?.categoryId;
    unawaited(_loadCategories());
  }

  @override
  void dispose() {
    _title.dispose();
    _amount.dispose();
    super.dispose();
  }

  Future<void> _loadCategories() async {
    final income = _isIncome;
    final categories = await loadCategories(
      getIt<TransactionCategoryRepository>(),
      income ? TransactionType.income : TransactionType.expense,
    );
    if (!mounted || income != _isIncome) return;
    setState(() => _categories = categories);
  }

  void _setIncome(bool income) {
    setState(() {
      _isIncome = income;
      _categoryId = null;
    });
    unawaited(_loadCategories());
  }

  Future<bool> _save() {
    final original = widget.payment;
    final cubit = context.read<RecurringPaymentCubit>();
    final payment = buildRecurringPaymentToSave(
      isEditing: original != null,
      original: original,
      title: _title.text.trim(),
      amountCents: parseAmountCentsOrNull(_amount.text)!,
      isIncome: _isIncome,
      categoryId: _categoryId!,
      cycle: _cycle,
      nextDueDate: _nextDueDate,
      now: DateTime.now(),
    );
    return original == null
        ? cubit.createPayment(payment)
        : cubit.updatePayment(payment);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FinanceFormPage(
      title: widget.payment == null ? l10n.newRecurring : l10n.editRecurring,
      saveLabel: l10n.saveRecurringPayment,
      onSave: _save,
      children: [
        ViewSwitcher<bool>(
          options: {false: l10n.expense, true: l10n.income},
          selected: _isIncome,
          onSelected: _setIncome,
        ),
        const SizedBox(height: 12),
        FormInput(
          controller: _title,
          label: l10n.fieldTitle,
          autofocus: widget.payment == null,
          validator: requiredText(l10n.errorTitleRequired),
        ),
        const SizedBox(height: 12),
        AmountField(controller: _amount),
        CategoryStrip(
          categories: _categories,
          selectedId: _categoryId,
          onSelected: (id) => setState(() => _categoryId = id),
        ),
        FormHeading(l10n.cycleLabel),
        ChoicePills<RecurringCycle>(
          options: [
            for (final cycle in RecurringCycle.values)
              (cycle, cycleName(l10n, cycle)),
          ],
          selected: _cycle,
          onSelected: (value) => setState(() => _cycle = value),
        ),
        DatePills(
          heading: _isIncome ? l10n.nextIncome : l10n.nextDue,
          presets: comingDays(l10n),
          date: _nextDueDate,
          first: dayFromToday(),
          last: DateTime(2100),
          onChanged: (date) => setState(() => _nextDueDate = date),
        ),
      ],
    );
  }
}
