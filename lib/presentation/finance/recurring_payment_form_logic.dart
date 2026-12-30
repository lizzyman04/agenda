import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/recurring/recurring_cycle.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';

/// Pure logic extracted from `RecurringPaymentFormScreen`'s `_loadCategories`
/// and `_save` methods, so the screen widget can stay under the
/// architecture line-count limit.

/// Loads the categories of [type] used by the form.
///
/// Returns an empty list on failure.
Future<List<TransactionCategory>> loadCategories(
  TransactionCategoryRepository repo,
  TransactionType type,
) async {
  final result = await repo.getByType(type);
  if (result is Success<List<TransactionCategory>>) {
    return result.value;
  }
  return const [];
}

/// Builds the [RecurringPayment] to persist, mirroring the previous inline
/// `_save()` construction verbatim — including the `isActive: true`
/// create-default.
RecurringPayment buildRecurringPaymentToSave({
  required bool isEditing,
  required RecurringPayment? original,
  required String title,
  required int amountCents,
  required bool isIncome,
  required int categoryId,
  required RecurringCycle cycle,
  required DateTime nextDueDate,
  required DateTime now,
}) {
  if (isEditing && original != null) {
    return original.copyWith(
      title: title,
      amountCents: amountCents,
      isIncome: isIncome,
      categoryId: categoryId,
      cycle: cycle,
      nextDueDate: nextDueDate,
      updatedAt: now,
    );
  }
  return RecurringPayment(
    id: 0,
    title: title,
    amountCents: amountCents,
    isIncome: isIncome,
    categoryId: categoryId,
    cycle: cycle,
    nextDueDate: nextDueDate,
    isActive: true,
    createdAt: now,
    updatedAt: now,
  );
}
