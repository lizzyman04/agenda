import 'dart:async';

import 'package:agenda/application/finance/transaction/transaction_cubit.dart';
import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/transaction_form_logic.dart';
import 'package:agenda/presentation/finance/transaction_form_model.dart';
import 'package:agenda/presentation/finance/wallets/widgets/wallet_strip.dart';
import 'package:agenda/presentation/finance/widgets/form/amount_display.dart';
import 'package:agenda/presentation/finance/widgets/form/category_strip.dart';
import 'package:agenda/presentation/finance/widgets/form/date_pills.dart';
import 'package:agenda/presentation/finance/widgets/form/finance_form_page.dart';
import 'package:agenda/presentation/finance/widgets/form/number_pad.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Creates or edits a transaction: the amount on a number pad, then the
/// category, note and date.
class TransactionFormScreen extends StatefulWidget {
  const TransactionFormScreen({super.key, this.transaction});

  final Transaction? transaction;

  @override
  State<TransactionFormScreen> createState() => _TransactionFormScreenState();
}

class _TransactionFormScreenState extends State<TransactionFormScreen> {
  late final TextEditingController _note;
  late final TransactionFormModel _model;

  @override
  void initState() {
    super.initState();
    _note = TextEditingController(text: widget.transaction?.note ?? '');
    _model = TransactionFormModel.from(widget.transaction);
    final wallets = context.read<WalletCubit>().state;
    _model.walletId = wallets.idFor(widget.transaction);
    unawaited(_load());
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final data = await loadTransactionFormData(
      getIt<TransactionCategoryRepository>(),
      getIt<GoalRepository>(),
    );
    if (!mounted) return;
    setState(() {
      _model
        ..allCategories = data.categories
        ..activeGoals = data.activeGoals;
    });
  }

  Future<bool> _save() {
    final original = widget.transaction;
    final note = _note.text.trim();
    final cubit = context.read<TransactionCubit>();
    unawaited(context.read<WalletCubit>().markUsed(_model.walletId));
    final transaction = buildTransactionToSave(
      original: original,
      type: _model.type,
      amountCents: parseAmountCentsOrNull(_model.amountText)!,
      categoryId: _model.categoryId!,
      date: _model.date,
      note: note.isEmpty ? null : note,
      linkedGoalId: _model.goalId,
      walletId: _model.walletId,
      now: DateTime.now(),
    );
    return original == null
        ? cubit.createTransaction(transaction)
        : cubit.updateTransaction(transaction);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FinanceFormPage(
      title:
          widget.transaction == null
              ? l10n.newTransaction
              : l10n.editTransaction,
      saveLabel: l10n.saveTransaction,
      onSave: _save,
      keypad: NumberPad(
        text: _model.amountText,
        onChanged: (text) => setState(() => _model.amountText = text),
      ),
      children: [
        ViewSwitcher<TransactionType>(
          options: {
            TransactionType.expense: l10n.expense,
            TransactionType.income: l10n.income,
          },
          selected: _model.type,
          onSelected: (type) => setState(() => _model.changeType(type)),
        ),
        AmountDisplay(text: _model.amountText),
        CategoryStrip(
          categories: _model.categories,
          selectedId: _model.categoryId,
          onSelected: (id) => setState(() => _model.categoryId = id),
        ),
        WalletStrip(
          selectedId: _model.walletId,
          onSelected: (id) => setState(() => _model.walletId = id),
        ),
        const SizedBox(height: 12),
        FormInput(controller: _note, label: l10n.fieldNote),
        DatePills(
          heading: l10n.fieldDate,
          presets: [
            (dayFromToday(), l10n.dueToday),
            (dayFromToday(days: -1), l10n.dayYesterday),
          ],
          date: _model.date,
          first: DateTime(2020),
          last: DateTime(2100),
          onChanged: (date) => setState(() => _model.date = date),
        ),
        if (_model.offersGoal) ...[
          FormHeading(l10n.transactionGoal),
          ChoicePills<int?>(
            options: [
              (null, l10n.noLink),
              for (final goal in _model.activeGoals) (goal.id, goal.title),
            ],
            selected: _model.goalId,
            onSelected: (id) => setState(() => _model.goalId = id),
          ),
        ],
      ],
    );
  }
}
