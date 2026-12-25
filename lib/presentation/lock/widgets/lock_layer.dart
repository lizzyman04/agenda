import 'dart:async';

import 'package:agenda/presentation/lock/screens/lock_screen.dart';
import 'package:flutter/material.dart';

/// Key of the lock layer's [FadeTransition] (unlock fade, tests).
const Key lockFadeKey = ValueKey('lock-fade');

/// The lock screen on its own Navigator, one per lock episode.
///
/// Appears at once on lock and fades out over 150 ms on unlock, or at once
/// when animations are off. While fading it takes no input.
class LockLayer extends StatefulWidget {
  const LockLayer({required this.locked, required this.epoch, super.key});

  /// Whether the layer covers the app and takes input.
  final bool locked;

  /// The lock episode (`AppLockState.epoch`). A new one drops every route
  /// on the layer and starts a fresh [LockScreen].
  final int epoch;

  @override
  State<LockLayer> createState() => _LockLayerState();
}

class _LockLayerState extends State<LockLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fade = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 150),
    value: widget.locked ? 1 : 0,
  )..addStatusListener(_onStatus);

  void _onStatus(AnimationStatus status) {
    if (status.isDismissed && mounted) setState(() {});
  }

  @override
  void didUpdateWidget(LockLayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    final newEpisode = !oldWidget.locked || widget.epoch != oldWidget.epoch;
    if (widget.locked && newEpisode) {
      // A soft keyboard opened by a hidden field must not stay up.
      FocusManager.instance.primaryFocus?.unfocus();
      _fade.value = 1;
    } else if (!widget.locked && oldWidget.locked) {
      if (MediaQuery.disableAnimationsOf(context)) {
        _fade.value = 0;
      } else {
        unawaited(_fade.reverse(from: 1));
      }
    }
  }

  @override
  void dispose() {
    _fade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.locked && _fade.isDismissed) return const SizedBox.shrink();
    // The structure stays the same while fading, so the lock screen keeps
    // its state; it only stops taking input and leaves the semantics tree.
    return IgnorePointer(
      ignoring: !widget.locked,
      child: ExcludeSemantics(
        excluding: !widget.locked,
        child: FadeTransition(
          key: lockFadeKey,
          opacity: _fade,
          child: _LockNavigator(key: ValueKey(widget.epoch)),
        ),
      ),
    );
  }
}

class _LockNavigator extends StatelessWidget {
  const _LockNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp's HeroController belongs to the app Navigator; sharing it
    // with a second Navigator asserts, so the lock layer opts out.
    // Its own messenger keeps the app's SnackBars, which MaterialApp would
    // show on every Scaffold, and their actions off the lock screen.
    return ScaffoldMessenger(
      child: HeroControllerScope.none(
        child: Navigator(
          onGenerateRoute:
              (_) => PageRouteBuilder<void>(
                pageBuilder: (_, _, _) => const LockScreen(),
              ),
        ),
      ),
    );
  }
}
