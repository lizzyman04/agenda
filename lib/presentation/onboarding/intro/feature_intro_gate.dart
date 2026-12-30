import 'dart:async';

import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/application/lock/app_lock_state.dart';
import 'package:agenda/application/onboarding/feature_intro_cubit.dart';
import 'package:agenda/application/shared/daily_quote/daily_quote_cubit.dart';
import 'package:agenda/presentation/onboarding/intro/feature_intro_open.dart';
import 'package:agenda/presentation/onboarding/intro/feature_intro_sheet.dart';
import 'package:agenda/presentation/shell/shell_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Introduces an unused feature over [child], at most once every seven days
/// (UX-13).
///
/// It looks for a quiet moment: when the app comes back, is unlocked, or the
/// user changes tabs, and never over another screen, the lock or before the
/// quote of the day.
class FeatureIntroGate extends StatefulWidget {
  const FeatureIntroGate({required this.child, super.key});

  final Widget child;

  @override
  State<FeatureIntroGate> createState() => _FeatureIntroGateState();
}

class _FeatureIntroGateState extends State<FeatureIntroGate> {
  // Later than the quote (700 ms) and the auto-start notice (1200 ms).
  static const Duration _settle = Duration(milliseconds: 1800);

  late final AppLifecycleListener _lifecycle;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _schedule);
    appTab.addListener(_schedule);
    _schedule();
  }

  @override
  void dispose() {
    _timer?.cancel();
    appTab.removeListener(_schedule);
    _lifecycle.dispose();
    super.dispose();
  }

  void _schedule() {
    _timer?.cancel();
    if (!context.read<FeatureIntroCubit>().isDue(DateTime.now())) return;
    _timer = Timer(_settle, () => unawaited(_show()));
  }

  bool get _free {
    final lock = context.read<AppLockCubit>().state;
    return (ModalRoute.of(context)?.isCurrent ?? true) &&
        !lock.locked &&
        !lock.obscured &&
        !context.read<DailyQuoteCubit>().isDue(DateTime.now());
  }

  Future<void> _show() async {
    final now = DateTime.now();
    final intros = context.read<FeatureIntroCubit>();
    if (!_free || !intros.isDue(now)) return;
    final feature = await intros.next(now);
    if (feature == null || !mounted || !_free || !intros.isDue(now)) return;
    unawaited(intros.markIntroduced(feature, now));
    final answer = await showFeatureIntro(context, feature);
    if (!mounted) return;
    switch (answer) {
      case IntroAnswer.open:
        openFeature(context, feature);
      case IntroAnswer.never:
        await intros.setEnabled(enabled: false);
      case IntroAnswer.later || null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) =>
      BlocListener<AppLockCubit, AppLockState>(
        listenWhen: (before, after) => before.locked && !after.locked,
        listener: (_, _) => _schedule(),
        child: widget.child,
      );
}
