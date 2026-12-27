import 'dart:async';

import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/application/finance/payment/payment_recorder.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/domain/finance/category/transaction_category_repository.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_direction.dart';
import 'package:agenda/domain/finance/debt/debt_payments.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/widgets/pay_sheet.dart';
import 'package:agenda/presentation/tasks/task_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Asks how much of [debt] was paid and records it, with undo.
Future<void> payDebt(BuildContext context, Debt debt) async {
  final toPay = debt.direction == DebtDirection.toPay;
  final type = toPay ? TransactionType.expense : TransactionType.income;
  final categories = await _categoriesOf(type);
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context);
  final entry = await _askPayment(
    context,
    PaySheet(
      title: debt.title,
      actionLabel: toPay ? l10n.paymentRecord : l10n.paymentRecordReceived,
      amountCents: debt.remainingCents,
      type: type,
      categories: categories,
      categoryId: _otherIn(categories),
    ),
  );
  if (entry == null || !context.mounted) return;
  await _apply(
    context,
    l10n.paymentRecorded,
    () => getIt<PaymentRecorder>().payDebt(debt.id, entry),
  );
}

/// Records that [payment] was paid and moves it to its next date, with undo.
Future<void> payRecurring(
  BuildContext context,
  RecurringPayment payment,
) async {
  final reload = context.read<RecurringPaymentCubit>().start;
  final categories = await _categoriesOf(TransactionType.expense);
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context);
  final known = categories.any((c) => c.id == payment.categoryId);
  final entry = await _askPayment(
    context,
    PaySheet(
      title: payment.title,
      actionLabel: l10n.paymentRecord,
      amountCents: payment.amountCents,
      type: TransactionType.expense,
      categories: categories,
      categoryId: known ? payment.categoryId : null,
    ),
  );
  if (entry == null || !context.mounted) return;
  await _apply(
    context,
    l10n.paymentRecorded,
    () => getIt<PaymentRecorder>().payRecurring(payment.id, entry),
    reload,
  );
}

/// Takes back the payment at [index] of the debt [id], with undo.
Future<void> removeDebtPayment(BuildContext context, int id, int index) =>
    _apply(
      context,
      AppLocalizations.of(context).paymentRemoved,
      () => getIt<PaymentRecorder>().removeFromDebt(id, index),
    );

/// Takes back the payment at [index] of the recurring payment [id], with undo.
Future<void> removeRecurringPayment(BuildContext context, int id, int index) =>
    _apply(
      context,
      AppLocalizations.of(context).paymentRemoved,
      () => getIt<PaymentRecorder>().removeFromRecurring(id, index),
      context.read<RecurringPaymentCubit>().start,
    );

Future<PaymentEntry?> _askPayment(BuildContext context, PaySheet sheet) =>
    showModalBottomSheet<PaymentEntry>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => sheet,
    );

// The debts watch the database; the recurring payments need [reload].
Future<void> _apply(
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

Future<List<TransactionCategory>> _categoriesOf(TransactionType type) async {
  final found = await getIt<TransactionCategoryRepository>().getByType(type);
  return found is Success<List<TransactionCategory>> ? found.value : const [];
}

// The built-in "Other": a debt has no category of its own.
int? _otherIn(List<TransactionCategory> categories) =>
    categories.where((c) => c.isDefault && c.nameEn == 'Other').firstOrNull?.id;
