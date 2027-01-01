import 'package:agenda/application/finance/goal/goal_list_cubit.dart';
import 'package:agenda/application/finance/goal/goal_list_state.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_state.dart';
import 'package:agenda/application/finance/wallet/wallet_cubit.dart';
import 'package:agenda/domain/finance/goal/goals_progress.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/domain/finance/recurring/recurring_payments.dart';
import 'package:agenda/domain/finance/wallet/wallet.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/wallets/money_moves.dart';
import 'package:agenda/presentation/finance/wallets/widgets/move_answer.dart';
import 'package:agenda/presentation/finance/wallets/widgets/move_sheet.dart';
import 'package:agenda/presentation/finance/wallets/widgets/wallet_sheet.dart';
import 'package:agenda/presentation/finance/wallets/widgets/wallet_strip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Opens [sheet] and waits for its answer.
Future<T?> askSheet<T>(BuildContext context, Widget sheet) =>
    showModalBottomSheet(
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
  final answer = await askSheet<WalletAnswer>(
    context,
    WalletSheet(wallet: wallet),
  );
  if (answer == null) return;
  final saved = await switch ((wallet, answer.name)) {
    (null, final name) => cubit.create(name ?? ''),
    (final wallet?, null) => cubit.delete(wallet),
    (final wallet?, final name?) => cubit.rename(wallet, name),
  };
  if (!saved) messenger.showSnackBar(SnackBar(content: Text(failed)));
}

/// Moves money from a wallet to a goal, a bill or another wallet, with undo.
Future<void> moveMoney(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final state = context.read<WalletCubit>().state;
  final goals = context.read<GoalListCubit>().state;
  final recurring = context.read<RecurringPaymentCubit>().state;
  final bills = _bills(
    recurring is RecurringPaymentLoaded ? recurring.payments : const [],
  );
  final targets = {
    MoveKind.goal: [
      if (goals is GoalListLoaded)
        for (final goal in goals.goals)
          if (goal.leftCents(goals.taggedCents[goal.id] ?? 0) > 0)
            (id: goal.id, title: goal.title, amountCents: null),
    ],
    MoveKind.bill: [
      for (final bill in bills)
        (id: bill.id, title: bill.title, amountCents: bill.remainingCents),
    ],
    MoveKind.wallet: walletTargets(l10n, state.wallets),
  };
  final fromId = state.lastUsedId;
  if (fromId == null || targets.values.every((t) => t.isEmpty)) {
    final nowhere = SnackBar(content: Text(l10n.moveNowhere));
    ScaffoldMessenger.of(context).showSnackBar(nowhere);
    return;
  }
  final answer = await askSheet<MoveAnswer>(
    context,
    MoveSheet(fromId: fromId, targets: targets),
  );
  if (answer == null || !context.mounted) return;
  final title =
      targets[answer.kind]!.firstWhere((t) => t.id == answer.toId).title;
  await saveMove(context, answer, title: title, bills: bills);
}

/// The wallets money can go to; none when there is only one.
List<MoveTarget> walletTargets(AppLocalizations l10n, List<Wallet> wallets) => [
  for (final wallet in wallets)
    if (wallets.length > 1)
      (id: wallet.id, title: walletName(l10n, wallet), amountCents: null),
];

/// The active bills, soonest first.
List<RecurringPayment> _bills(List<RecurringPayment> all) =>
    all.where((p) => p.isActive && !p.isIncome).toList()
      ..sort((a, b) => a.nextDueDate.compareTo(b.nextDueDate));
