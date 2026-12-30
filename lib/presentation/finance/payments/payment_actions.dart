import 'dart:async';

import 'package:agenda/application/finance/payment/payment_recorder.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/finance/debt/debt.dart';
import 'package:agenda/domain/finance/debt/debt_direction.dart';
import 'package:agenda/domain/finance/debt/debt_payments.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/payment_apply.dart';
import 'package:agenda/presentation/finance/payments/widgets/pay_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Asks how much of [debt] was paid and records it, with undo.
Future<void> payDebt(BuildContext context, Debt debt) async {
  final toPay = debt.direction == DebtDirection.toPay;
  final type = toPay ? TransactionType.expense : TransactionType.income;
  final categories = await categoriesOf(type);
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context);
  final answer = await _askPayment(
    context,
    PaySheet(
      title: debt.title,
      actionLabel: toPay ? l10n.paymentRecord : l10n.paymentRecordReceived,
      amountCents: debt.remainingCents,
      type: type,
      categories: categories,
      categoryId: otherIn(categories),
    ),
  );
  if (answer == null || !context.mounted) return;
  await applyPayment(
    context,
    l10n.paymentRecorded,
    () => getIt<PaymentRecorder>().payDebt(debt.id, answer.entry),
  );
}

/// Asks how much of [payment] was paid or received, and what happens to the
/// rest, with undo.
Future<void> payRecurring(
  BuildContext context,
  RecurringPayment payment,
) async {
  final reload = context.read<RecurringPaymentCubit>().start;
  final type =
      payment.isIncome ? TransactionType.income : TransactionType.expense;
  final categories = await categoriesOf(type);
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context);
  final answer = await _askPayment(
    context,
    PaySheet(
      title: payment.title,
      actionLabel:
          payment.isIncome ? l10n.paymentRecordReceived : l10n.paymentRecord,
      amountCents: payment.remainingCents,
      type: type,
      categories: categories,
      categoryId: categoryFor(payment, categories),
      asksForRest: true,
    ),
  );
  if (answer == null || !context.mounted) return;
  await applyPayment(
    context,
    l10n.paymentRecorded,
    () => getIt<PaymentRecorder>().payRecurring(
      payment.id,
      answer.entry,
      restPending: answer.restPending,
    ),
    reload,
  );
}

/// Takes back the payment at [index] of the debt [id], with undo.
Future<void> removeDebtPayment(BuildContext context, int id, int index) =>
    applyPayment(
      context,
      AppLocalizations.of(context).paymentRemoved,
      () => getIt<PaymentRecorder>().removeFromDebt(id, index),
    );

/// Takes back the payment at [index] of the recurring payment [id], with undo.
Future<void> removeRecurringPayment(BuildContext context, int id, int index) =>
    applyPayment(
      context,
      AppLocalizations.of(context).paymentRemoved,
      () => getIt<PaymentRecorder>().removeFromRecurring(id, index),
      context.read<RecurringPaymentCubit>().start,
    );

Future<PayAnswer?> _askPayment(BuildContext context, PaySheet sheet) =>
    showModalBottomSheet<PayAnswer>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => sheet,
    );
