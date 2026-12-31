import 'dart:async';

import 'package:agenda/application/finance/goal/goal_list_cubit.dart';
import 'package:agenda/application/finance/goal/goal_list_state.dart';
import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/application/lock/app_lock_state.dart';
import 'package:agenda/application/shared/daily_quote/daily_quote_cubit.dart';
import 'package:agenda/domain/finance/goal/goal_plan.dart';
import 'package:agenda/domain/notifications/rules/day_math.dart';
import 'package:agenda/presentation/shell/shell_navigation.dart';
import 'package:agenda/presentation/today/widgets/quote/daily_quote_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Shows the quote of the day over [child], the first time Hoje is in view
/// each day (UX-10).
///
/// It never interrupts: not over the lock screen, not on another tab or
/// screen, and so not when a notification opened the app. Then it waits for
/// the next return to the app.
class DailyQuoteGate extends StatefulWidget {
  const DailyQuoteGate({required this.child, super.key});

  final Widget child;

  @override
  State<DailyQuoteGate> createState() => _DailyQuoteGateState();
}

class _DailyQuoteGateState extends State<DailyQuoteGate> {
  // Lets Hoje draw, and a notification tap open its screen, first.
  static const Duration _settle = Duration(milliseconds: 700);

  late final AppLifecycleListener _lifecycle;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _schedule);
    _schedule();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  void _schedule() {
    _timer?.cancel();
    if (!context.read<DailyQuoteCubit>().isDue(DateTime.now())) return;
    _timer = Timer(_settle, _show);
  }

  void _show() {
    final now = DateTime.now();
    final quotes = context.read<DailyQuoteCubit>();
    final lock = context.read<AppLockCubit>().state;
    final free = ModalRoute.of(context)?.isCurrent ?? true;
    if (!free || lock.locked || lock.obscured) return;
    if (appTab.value != AppTab.today || !quotes.isDue(now)) return;
    unawaited(quotes.markShown(now));
    unawaited(showDailyQuote(context, now, goal: _goal(now)));
  }

  /// The closest goal, every other day; the days between keep their variety.
  DailyGoal? _goal(DateTime now) {
    final state = context.read<GoalListCubit>().state;
    if (state is! GoalListLoaded || epochDay(now).isOdd) return null;
    final goal = nearGoals(state.goals, state.taggedCents, now).firstOrNull;
    if (goal == null) return null;
    return (
      title: goal.title,
      progress: goal.progressPercent(state.taggedCents[goal.id] ?? 0),
      daysLeft: epochDay(goal.deadline!) - epochDay(now),
    );
  }

  @override
  Widget build(BuildContext context) =>
      BlocListener<AppLockCubit, AppLockState>(
        listenWhen: (before, after) => before.locked && !after.locked,
        listener: (_, _) => _schedule(),
        child: widget.child,
      );
}
