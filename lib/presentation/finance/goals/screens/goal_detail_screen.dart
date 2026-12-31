import 'package:agenda/application/finance/goal/goal_cubit.dart';
import 'package:agenda/application/finance/goal/goal_state.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_cubit.dart';
import 'package:agenda/application/finance/recurring/recurring_payment_state.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/goals/screens/goal_form_screen.dart';
import 'package:agenda/presentation/finance/goals/widgets/add_contribution_sheet.dart';
import 'package:agenda/presentation/finance/goals/widgets/delete_goal_dialog.dart';
import 'package:agenda/presentation/finance/goals/widgets/goal_detail_body.dart';
import 'package:agenda/presentation/finance/payments/payment_apply.dart';
import 'package:agenda/presentation/finance/wallets/save_to_goal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Detail screen for a single savings goal.
///
/// Owns the [GoalCubit] for one goal and wires the AppBar actions. All body
/// rendering lives in [GoalDetailBody]; the sheet and dialog are separate
/// presentation-only widgets under `../widgets/`.
class GoalDetailScreen extends StatelessWidget {
  const GoalDetailScreen({required this.goalId, super.key});

  final int goalId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<GoalCubit>()..loadGoal(goalId),
      child: _GoalDetailView(goalId: goalId),
    );
  }
}

class _GoalDetailView extends StatelessWidget {
  const _GoalDetailView({required this.goalId});

  final int goalId;

  /// Opens the contribution sheet and applies the result after it closes.
  ///
  /// The sheet owns its own controllers and returns the contribution via
  /// `Navigator.pop`; the mutation runs only once the sheet has fully closed,
  /// so no emit interleaves with teardown and no controller is touched after
  /// disposal.
  Future<void> _addContribution(BuildContext context) async {
    final cubit = context.read<GoalCubit>();

    final answer = await showModalBottomSheet<ContributionAnswer>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const AddContributionSheet(),
    );

    if (answer == null) return;
    final (:contribution, :walletId) = answer;
    if (walletId == null) return cubit.addContribution(goalId, contribution);
    final state = cubit.state;
    if (state is! GoalLoaded || !context.mounted) return;
    await applyPayment(
      context,
      AppLocalizations.of(context).moveDone,
      () => saveContribution(state.goal, contribution, walletId),
      // The undo outlives the page.
      () async => cubit.isClosed ? null : await cubit.loadGoal(goalId),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final cubit = context.read<GoalCubit>();
    final navigator = Navigator.of(context);

    if (await showDeleteGoalDialog(context)) {
      await cubit.softDeleteGoal(goalId);
      navigator.pop();
    }
  }

  Future<void> _openEditForm(BuildContext context) async {
    final cubit = context.read<GoalCubit>();
    final state = cubit.state;
    if (state is! GoalLoaded) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GoalFormScreen(goal: state.goal),
      ),
    );
    // The form saves on its own; show what it saved.
    if (!cubit.isClosed) await cubit.loadGoal(goalId);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = context.watch<GoalCubit>().state;
    final recurring = context.watch<RecurringPaymentCubit>().state;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          state is GoalLoaded ? state.goal.title : l10n.goalsTabLabel,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.editButton,
            onPressed: () => _openEditForm(context),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: l10n.deleteGoal,
            onPressed: () => _confirmDelete(context),
          ),
        ],
      ),
      body: switch (state) {
        GoalInitial() || GoalLoading() => const Center(
          child: CircularProgressIndicator(),
        ),
        GoalError() => Center(child: Text(l10n.errorLoadFailed)),
        GoalLoaded(
          :final goal,
          :final taggedTransactionsCents,
          :final tagged,
        ) =>
          GoalDetailBody(
            goal: goal,
            taggedTransactionsCents: taggedTransactionsCents,
            tagged: tagged,
            payments:
                recurring is RecurringPaymentLoaded
                    ? recurring.payments
                    : const [],
          ),
      },
      bottomNavigationBar:
          state is GoalLoaded
              ? SafeArea(
                minimum: const EdgeInsets.fromLTRB(14, 8, 14, 14),
                child: FilledButton(
                  onPressed: () => _addContribution(context),
                  child: Text(l10n.addContribution),
                ),
              )
              : null,
    );
  }
}
