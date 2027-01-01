import 'package:agenda/application/finance/budget/budget_cubit.dart';
import 'package:agenda/application/finance/budget/budget_state.dart';
import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/application/finance/wallet/money_mover.dart';
import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/payment_apply.dart';
import 'package:agenda/presentation/finance/transaction_form_logic.dart';
import 'package:agenda/presentation/finance/wallets/money_moves.dart';
import 'package:agenda/presentation/finance/wallets/save_to_goal.dart';
import 'package:agenda/presentation/finance/wallets/wallet_actions.dart';
import 'package:agenda/presentation/finance/wallets/widgets/budget_line.dart';
import 'package:agenda/presentation/finance/wallets/widgets/entry_sheet.dart';
import 'package:agenda/presentation/finance/wallets/widgets/move_answer.dart';
import 'package:agenda/presentation/finance/wallets/widgets/operation_sheet.dart';
import 'package:agenda/presentation/finance/widgets/form/date_pills.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Deposits into, withdraws from or transfers out of a wallet, with undo.
/// Each becomes an ordinary record, as if typed in the full form.
Future<void> operateWallet(
  BuildContext context,
  int walletId, [
  WalletOperation operation = WalletOperation.deposit,
]) async {
  final l10n = AppLocalizations.of(context);
  final wallets = context.read<WalletCubit>();
  final budget = context.read<BudgetCubit>();
  final data = await loadTransactionFormData(
    getIt<TransactionCategoryRepository>(),
    getIt<GoalRepository>(),
  );
  await budget.reload();
  if (!context.mounted) return;
  final budgets = switch (budget.state) {
    BudgetLoaded(:final budgets) => budgets,
    _ => const <int, ({int limitCents, int spentCents})>{},
  };
  final choices = (
    categories: {
      for (final type in TransactionType.values)
        type: _ordered(data.categories, type, budgets),
    },
    goals: [for (final g in data.activeGoals) (id: g.id, title: g.title)],
    budgets: budgets,
  );
  final answer = await askSheet<Object>(
    context,
    OperationSheet(
      walletId: walletId,
      operation: operation,
      choices: choices,
      targets: walletTargets(l10n, wallets.state.wallets),
    ),
  );
  if (!context.mounted) return;
  switch (answer) {
    case final MoveAnswer move:
      await saveMove(context, move);
    case final EntryAnswer entry:
      final goal =
          choices.goals.where((g) => g.id == entry.goalId).firstOrNull;
      await applyPayment(
        context,
        entry.type == TransactionType.income
            ? l10n.walletDeposited
            : l10n.walletWithdrawn,
        () => _save(entry, goal?.title),
      );
      await wallets.markUsed(entry.walletId);
  }
}

/// "Other" first, so that choosing is optional, then those with a budget.
List<TransactionCategory> _ordered(
  List<TransactionCategory> all,
  TransactionType type,
  BudgetsByCategory budgets,
) {
  final own = all.where((c) => c.type == type).toList();
  final other = otherIn(own);
  bool limited(TransactionCategory c) => (budgets[c.id]?.limitCents ?? 0) > 0;
  return [
    ...own.where((c) => c.id == other),
    ...own.where((c) => c.id != other && limited(c)),
    ...own.where((c) => c.id != other && !limited(c)),
  ];
}

/// A withdrawal for a goal is money saved. A deposit for one is the income
/// and then the saving: both are recorded, or neither is.
Future<PaymentUndo?> _save(EntryAnswer entry, String? goalTitle) async {
  final day = dayFromToday();
  Future<PaymentUndo?> toGoal(int goalId) => saveToGoal(
    goalId,
    entry.note ?? goalTitle ?? '',
    entry.walletId,
    entry.amountCents,
    day,
  );
  final goalId = entry.goalId;
  if (goalId != null && entry.type == TransactionType.expense) {
    return toGoal(goalId);
  }
  final undoEntry = await getIt<MoneyMover>().record(
    type: entry.type,
    walletId: entry.walletId,
    amountCents: entry.amountCents,
    categoryId: entry.categoryId,
    date: day,
    note: entry.note,
  );
  if (undoEntry == null || goalId == null) return undoEntry;
  final undoGoal = await toGoal(goalId);
  if (undoGoal == null) {
    await undoEntry();
    return null;
  }
  return () async {
    await undoGoal();
    await undoEntry();
  };
}
