import 'dart:async';

import 'package:agenda/application/finance/goal/goal_list_cubit.dart';
import 'package:agenda/application/finance/goal/goal_list_state.dart';
import 'package:agenda/domain/finance/goal/goal_plan.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment.dart';
import 'package:agenda/presentation/finance/goals/screens/goal_detail_screen.dart';
import 'package:agenda/presentation/today/widgets/goal_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The goals with a close deadline, on Hoje. Two at most, or they would push
/// the tasks off the screen.
class NearGoals extends StatelessWidget {
  const NearGoals({
    required this.today,
    required this.payments,
    required this.ink,
    super.key,
  });

  static const int _max = 2;

  final DateTime today;
  final List<RecurringPayment> payments;

  /// The text colour of the strip.
  final Color ink;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<GoalListCubit>().state;
    if (state is! GoalListLoaded) return const SizedBox.shrink();
    final tagged = state.taggedCents;
    return Column(
      children: [
        for (final goal in nearGoals(state.goals, tagged, today).take(_max))
          if (planGoal(goal, tagged[goal.id] ?? 0, payments, today)
              case final plan?)
            GoalCard(
              key: ValueKey(goal.id),
              goal: goal,
              taggedCents: tagged[goal.id] ?? 0,
              plan: plan,
              ink: ink,
              onTap:
                  () => unawaited(
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => GoalDetailScreen(goalId: goal.id),
                      ),
                    ),
                  ),
            ),
      ],
    );
  }
}
