import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/application/finance/payment/payment_recorder.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/wallet/money_mover.dart';
import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/payment_apply.dart';
import 'package:agenda/presentation/finance/wallets/save_to_goal.dart';
import 'package:agenda/presentation/finance/wallets/widgets/move_answer.dart';
import 'package:agenda/presentation/finance/widgets/form/date_pills.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Saves what a move sheet answered and offers undo. [title] names the goal
/// and [bills] holds the bill, when it goes to one.
Future<void> saveMove(
  BuildContext context,
  MoveAnswer answer, {
  String title = '',
  List<RecurringPayment> bills = const [],
}) async {
  final l10n = AppLocalizations.of(context);
  final cubit = context.read<WalletCubit>();
  await applyPayment(
    context,
    l10n.moveDone,
    () => _moveWithFee(answer, title, bills, l10n.transferFee),
    context.read<RecurringPaymentCubit>().start,
  );
  await cubit.markUsed(answer.fromId);
}

/// The move, then its fee as an expense of the wallet that pays it.
Future<PaymentUndo?> _moveWithFee(
  MoveAnswer answer,
  String title,
  List<RecurringPayment> bills,
  String feeNote,
) async {
  final undo = await _move(answer, title, bills);
  final fee = answer.fee;
  if (undo == null || fee == null) return undo;
  final categories = await categoriesOf(TransactionType.expense);
  return getIt<MoneyMover>().addFee(
    undo,
    note: feeNote,
    walletId: fee.walletId,
    amountCents: fee.cents,
    date: dayFromToday(),
    categoryId: otherIn(categories) ?? categories.firstOrNull?.id,
  );
}

Future<PaymentUndo?> _move(
  MoveAnswer answer,
  String title,
  List<RecurringPayment> bills,
) async {
  final MoveAnswer(:fromId, :amountCents, :kind, :toId) = answer;
  final day = dayFromToday();
  switch (kind) {
    case MoveKind.goal:
      return saveToGoal(toId, title, fromId, amountCents, day);
    case MoveKind.wallet:
      return getIt<MoneyMover>().toWallet(
        fromId: fromId,
        toId: toId,
        amountCents: amountCents,
        date: day,
      );
    case MoveKind.bill:
      final categories = await categoriesOf(TransactionType.expense);
      final bill = bills.firstWhere((b) => b.id == toId);
      return getIt<PaymentRecorder>().payRecurring(toId, (
        amountCents: amountCents,
        date: day,
        categoryId: categoryFor(bill, categories) ?? otherIn(categories),
        walletId: fromId,
      ), restPending: true);
  }
}
