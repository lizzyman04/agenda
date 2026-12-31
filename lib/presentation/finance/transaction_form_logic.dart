import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';

/// Result of [loadTransactionFormData]: everything the transaction form
/// needs to render, loaded in one awaited call.
class TransactionFormData {
  const TransactionFormData({
    required this.categories,
    required this.activeGoals,
  });

  final List<TransactionCategory> categories;
  final List<SavingsGoal> activeGoals;
}

/// Loads the categories and the goals still open.
Future<TransactionFormData> loadTransactionFormData(
  TransactionCategoryRepository categoryRepo,
  GoalRepository goalRepo,
) async {
  final categoriesResult = await categoryRepo.getAll();
  final categories = categoriesResult is Success<List<TransactionCategory>>
      ? categoriesResult.value
      : <TransactionCategory>[];

  final goalsResult = await goalRepo.getActiveGoals();
  final activeGoals = goalsResult is Success<List<SavingsGoal>>
      ? goalsResult.value
      : <SavingsGoal>[];

  return TransactionFormData(
    categories: categories,
    activeGoals: activeGoals,
  );
}

/// The transaction to save: a new one, or [original] with the changes.
Transaction buildTransactionToSave({
  required Transaction? original,
  required TransactionType type,
  required int amountCents,
  required int categoryId,
  required DateTime date,
  required DateTime now,
  String? note,
  int? linkedGoalId,
  int? walletId,
}) {
  if (original != null) {
    return original.copyWith(
      type: type,
      amountCents: amountCents,
      categoryId: categoryId,
      date: date,
      note: note,
      linkedGoalId: linkedGoalId,
      walletId: walletId,
      updatedAt: now,
    );
  }
  return Transaction(
    id: 0,
    type: type,
    amountCents: amountCents,
    categoryId: categoryId,
    date: date,
    note: note,
    linkedGoalId: linkedGoalId,
    walletId: walletId,
    createdAt: now,
    updatedAt: now,
  );
}

/// Resolves the display label for the selected category (verbatim from the
/// inline ternary previously in `build()`). [preferEnglish] is
/// `Localizations.localeOf(context).languageCode == 'en'`, kept as a bool so
/// this file stays Flutter-widget-free.
String resolveCategoryDisplay(
  TransactionCategory? category, {
  required bool preferEnglish,
  required String fallback,
}) {
  if (category == null) return fallback;
  return preferEnglish && category.nameEn != null
      ? category.nameEn!
      : category.namePtBr;
}
