import 'package:agenda/application/finance/goal/goal_list_cubit.dart';
import 'package:agenda/application/finance/goal/goal_list_state.dart';
import 'package:agenda/application/finance/payment/payment_ledger.dart';
import 'package:agenda/application/finance/payment/payment_recorder.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_state.dart';
import 'package:agenda/application/finance/wallet/money_mover.dart';
import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/finance/goal/goals_progress.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:agenda/domain/finance/transaction/transaction_type.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/payments/payment_apply.dart';
import 'package:agenda/presentation/finance/wallets/save_to_goal.dart';
import 'package:agenda/presentation/finance/wallets/widgets/move_sheet.dart';
import 'package:agenda/presentation/finance/wallets/widgets/wallet_sheet.dart';
import 'package:agenda/presentation/finance/wallets/widgets/wallet_strip.dart';
import 'package:agenda/presentation/finance/widgets/form/date_pills.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<T?> _ask<T>(BuildContext context, Widget sheet) => showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => sheet,
);

/// Creates a wallet, or renames or deletes [wallet].
Future<void> editWallet(BuildContext context, [Wallet? wallet]) async {
  final cubit = context.read<WalletCubit>();
  final messenger = ScaffoldMessenger.of(context);
  final failed = AppLocalizations.of(context).errorSaveFailed;
  final answer = await _ask<WalletAnswer>(context, WalletSheet(wallet: wallet));
  if (answer == null) return;
  final saved = await switch ((wallet, answer.name)) {
    (null, final name) => cubit.create(name ?? ''),
    (final wallet?, null) => cubit.delete(wallet),
    (final wallet?, final name?) => cubit.rename(wallet, name),
  };
  if (!saved) messenger.showSnackBar(SnackBar(content: Text(failed)));
}

/// Moves money from a wallet to a goal, a bill or another wallet, with undo.
/// With [from] it only goes from that wallet to another one.
Future<void> moveMoney(BuildContext context, {int? from}) async {
  final l10n = AppLocalizations.of(context);
  final cubit = context.read<WalletCubit>();
  final goals = context.read<GoalListCubit>().state;
  final recurring = context.read<RecurringPaymentCubit>().state;
  final bills = _bills(
    recurring is RecurringPaymentLoaded ? recurring.payments : const [],
  );
  final wallets = cubit.state.wallets;
  final targets = {
    MoveKind.goal: [
      if (from == null && goals is GoalListLoaded)
        for (final goal in goals.goals)
          if (goal.leftCents(goals.taggedCents[goal.id] ?? 0) > 0)
            (id: goal.id, title: goal.title, amountCents: null),
    ],
    MoveKind.bill: [
      for (final bill in from == null ? bills : const <RecurringPayment>[])
        (id: bill.id, title: bill.title, amountCents: bill.remainingCents),
    ],
    MoveKind.wallet: [
      for (final wallet in wallets)
        if (wallets.length > 1)
          (id: wallet.id, title: walletName(l10n, wallet), amountCents: null),
    ],
  };
  final fromId = from ?? cubit.state.lastUsedId;
  if (fromId == null || targets.values.every((t) => t.isEmpty)) {
    final nowhere = SnackBar(content: Text(l10n.moveNowhere));
    ScaffoldMessenger.of(context).showSnackBar(nowhere);
    return;
  }
  final answer = await _ask<MoveAnswer>(
    context,
    MoveSheet(fromId: fromId, targets: targets),
  );
  if (answer == null || !context.mounted) return;
  final title =
      targets[answer.kind]!.firstWhere((t) => t.id == answer.toId).title;
  await applyPayment(
    context,
    l10n.moveDone,
    () => _moveWithFee(answer, title, bills, l10n.transferFee),
    context.read<RecurringPaymentCubit>().start,
  );
  await cubit.markUsed(answer.fromId);
}

/// The active bills, soonest first.
List<RecurringPayment> _bills(List<RecurringPayment> all) =>
    all.where((p) => p.isActive && !p.isIncome).toList()
      ..sort((a, b) => a.nextDueDate.compareTo(b.nextDueDate));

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
