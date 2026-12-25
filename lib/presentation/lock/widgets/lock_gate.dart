import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/application/lock/app_lock_state.dart';
import 'package:agenda/presentation/lock/widgets/lock_layer.dart';
import 'package:agenda/presentation/lock/widgets/privacy_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Covers the whole app with the lock screen while [AppLockState.locked]
/// and with [PrivacyOverlay] while [AppLockState.obscured] (DATA-05).
///
/// Mounted from `MaterialApp.builder`, above the app Navigator. Layer
/// order: app, lock layer (own Navigator), overlay. Forwards `inactive`,
/// `hidden` and `resumed` to [AppLockCubit]. While locked the app is
/// [Offstage] with tickers off and keeps its navigation state. Locking is
/// instant and clears the app's SnackBars; unlock fades the [LockLayer].
/// System back while locked goes to the app Navigator.
class LockGate extends StatefulWidget {
  const LockGate({required this.child, super.key});

  /// The app Navigator from `MaterialApp.builder`.
  final Widget child;

  @override
  State<LockGate> createState() => _LockGateState();
}

class _LockGateState extends State<LockGate> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onInactive: () => context.read<AppLockCubit>().onInactive(),
      onHide: () => context.read<AppLockCubit>().onHidden(),
      onResume: () => context.read<AppLockCubit>().onResumed(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppLockCubit, AppLockState>(
      listenWhen: (a, b) => b.locked && (!a.locked || a.epoch != b.epoch),
      // An Undo from before the lock must not wait behind it. Cleared here,
      // not during a build: with a screen reader on it rebuilds at once.
      listener:
          (context, _) => ScaffoldMessenger.maybeOf(context)?.clearSnackBars(),
      builder:
          (context, state) => Stack(
            fit: StackFit.expand,
            children: [
              Offstage(
                offstage: state.locked,
                child: TickerMode(enabled: !state.locked, child: widget.child),
              ),
              LockLayer(locked: state.locked, epoch: state.epoch),
              if (state.obscured) const PrivacyOverlay(),
            ],
          ),
    );
  }
}
