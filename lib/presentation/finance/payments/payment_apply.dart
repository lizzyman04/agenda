import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:flutter/material.dart';
/// Runs [change], says it was [done] and offers undo.
///
/// The debts watch the database; the recurring payments need [reload].
Future<void> applyPayment(
  BuildContext context,
  String done,
  Future<PaymentUndo?> Function() change, [
  Future<void> Function()? reload,
]) async {
  // Read now: the undo outlives the page.
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final undo = await change();
  if (undo == null) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.errorSaveFailed)));
    return;
  }
  await reload?.call();
  offerUndo(messenger, l10n, done, () async {
    await undo();
    await reload?.call();
  });
}

/// The categories of [type]; none when they cannot be read.
Future<List<TransactionCategory>> categoriesOf(TransactionType type) async {
  final found = await getIt<TransactionCategoryRepository>().getByType(type);
  return found is Success<List<TransactionCategory>> ? found.value : const [];
}

/// The built-in "Other": a debt has no category of its own.
int? otherIn(List<TransactionCategory> categories) =>
    categories.where((c) => c.isDefault && c.nameEn == 'Other').firstOrNull?.id;

/// The category of [payment], unless it was deleted meanwhile.
int? categoryFor(
  RecurringPayment payment,
  List<TransactionCategory> categories,
) =>
    categories.any((c) => c.id == payment.categoryId)
        ? payment.categoryId
        : null;
