import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/wallets/widgets/budget_line.dart';
import 'package:agenda/presentation/finance/wallets/widgets/wallet_strip.dart';
import 'package:agenda/presentation/finance/widgets/form/amount_field.dart';
import 'package:agenda/presentation/finance/widgets/form/category_strip.dart';
import 'package:agenda/presentation/finance/widgets/form/finance_sheet.dart';
import 'package:agenda/presentation/tasks/form/widgets/form_primitives.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// What the sheet offers, in the order shown. The first category of each type
/// is the one selected.
typedef EntryChoices =
    ({
      Map<TransactionType, List<TransactionCategory>> categories,
      List<({int id, String title})> goals,
      BudgetsByCategory budgets,
    });

/// A deposit (income) or a withdrawal (expense) typed by the user.
typedef EntryAnswer =
    ({
      TransactionType type,
      int walletId,
      int amountCents,
      int categoryId,
      String? note,
      int? goalId,
    });

/// Asks for the amount of a deposit or a withdrawal; the rest is optional.
/// Pops with an [EntryAnswer].
class EntrySheet extends StatefulWidget {
  const EntrySheet({
    required this.type,
    required this.walletId,
    required this.choices,
    required this.header,
    super.key,
  });

  final TransactionType type;

  /// The wallet offered first.
  final int walletId;
  final EntryChoices choices;

  /// Shown above the amount.
  final Widget header;

  @override
  State<EntrySheet> createState() => _EntrySheetState();
}

class _EntrySheetState extends State<EntrySheet> {
  final _amount = TextEditingController();
  final _note = TextEditingController();
  final Map<TransactionType, int> _chosen = {};
  late int _walletId = widget.walletId;
  int? _goalId;

  List<TransactionCategory> get _categories =>
      widget.choices.categories[widget.type] ?? const [];

  int? get _categoryId =>
      _chosen[widget.type] ?? _categories.firstOrNull?.id;

  bool get _withdraws => widget.type == TransactionType.expense;

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  void _submit() {
    final note = _note.text.trim();
    Navigator.of(context).pop<EntryAnswer>((
      type: widget.type,
      walletId: _walletId,
      amountCents: parseAmountCentsOrNull(_amount.text)!,
      categoryId: _categoryId!,
      note: note.isEmpty ? null : note,
      goalId: _goalId,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final goals = widget.choices.goals;
    final several = context.watch<WalletCubit>().state.wallets.length > 1;
    return FinanceSheet(
      title: _withdraws ? l10n.walletWithdraw : l10n.walletDeposit,
      actionLabel: _withdraws ? l10n.walletWithdraw : l10n.walletDeposit,
      onSubmit: _submit,
      children: [
        widget.header,
        AmountField(controller: _amount),
        FormInput(controller: _note, label: l10n.noteOptional),
        if (several)
          WalletStrip(
            selectedId: _walletId,
            onSelected: (id) => setState(() => _walletId = id!),
          ),
        if (goals.isNotEmpty) ...[
          FormHeading(l10n.transactionGoal),
          ChoicePills<int?>(
            options: [
              (null, l10n.noLink),
              for (final goal in goals) (goal.id, goal.title),
            ],
            selected: _goalId,
            onSelected: (id) => setState(() => _goalId = id),
          ),
          if (_goalId != null) SheetHint(l10n.goalKeepsMoney),
        ],
        // Money saved in a goal is not spending, so no budget counts it.
        if (!_withdraws || _goalId == null)
          CategoryStrip(
            categories: _categories,
            selectedId: _categoryId,
            onSelected: (id) => setState(() => _chosen[widget.type] = id),
          ),
        if (_withdraws && _goalId == null)
          BudgetLine(
            budget: widget.choices.budgets[_categoryId],
            amount: _amount,
          ),
      ],
    );
  }
}
