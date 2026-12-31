import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/goal/savings_goal.dart';
import 'package:agenda/domain/finance/transaction/transaction.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';

/// What is filled in on the transaction form, apart from the note. The screen
/// changes it inside `setState`.
class TransactionFormModel {
  TransactionFormModel.from(Transaction? tx)
    : type = tx?.type ?? TransactionType.expense,
      amountText = formatCentsForInput(tx?.amountCents ?? 0),
      date = tx?.date ?? DateTime.now(),
      categoryId = tx?.categoryId,
      goalId = tx?.linkedGoalId;

  TransactionType type;

  /// As the number pad writes it.
  String amountText;
  DateTime date;
  int? categoryId;
  int? goalId;

  /// Null means the default wallet.
  int? walletId;

  List<TransactionCategory> allCategories = [];
  List<SavingsGoal> activeGoals = [];

  List<TransactionCategory> get categories =>
      allCategories.where((c) => c.type == type).toList();

  /// Only an expense can count towards a goal.
  bool get offersGoal =>
      type == TransactionType.expense && activeGoals.isNotEmpty;

  /// Each type has its own categories.
  void changeType(TransactionType value) {
    if (value == type) return;
    type = value;
    categoryId = null;
    if (value == TransactionType.income) goalId = null;
  }
}
