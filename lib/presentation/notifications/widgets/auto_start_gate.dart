import 'dart:async';

import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/application/lock/app_lock_state.dart';
import 'package:agenda/application/notifications/auto_start_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Tells the user once, over [child], that this device may drop reminders
/// while the app is closed.
///
/// It checks on every return to the app and every unlock, and waits while the lock or another
/// screen or dialog is in view.
class AutoStartGate extends StatefulWidget {
  const AutoStartGate({required this.child, super.key});

  final Widget child;

  @override
  State<AutoStartGate> createState() => _AutoStartGateState();
}

class _AutoStartGateState extends State<AutoStartGate> {
  // Later than the quote of the day, so the two never pile up.
  static const Duration _settle = Duration(milliseconds: 1200);

  late final AppLifecycleListener _lifecycle;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _schedule);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  void _schedule() {
    _timer?.cancel();
    if (!context.read<AutoStartCubit>().isDue) return;
    _timer = Timer(_settle, () => unawaited(_show()));
  }

  Future<void> _show() async {
    final cubit = context.read<AutoStartCubit>();
    final lock = context.read<AppLockCubit>().state;
    final free = ModalRoute.of(context)?.isCurrent ?? true;
    if (!free || lock.locked || lock.obscured || !cubit.isDue) return;
    unawaited(cubit.markTold());
    final open = await showDialog<bool>(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context);
        return AlertDialog(
          title: Text(l10n.autoStartTitle),
          content: Text(l10n.autoStartBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.autoStartLater),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.autoStartOpen),
            ),
          ],
        );
      },
    );
    if (open ?? false) await cubit.openSettings();
  }

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<AutoStartCubit, bool>(listener: (_, _) => _schedule()),
      BlocListener<AppLockCubit, AppLockState>(
        listenWhen: (before, after) => before.locked && !after.locked,
        listener: (_, _) => _schedule(),
      ),
    ],
    child: widget.child,
  );
}
