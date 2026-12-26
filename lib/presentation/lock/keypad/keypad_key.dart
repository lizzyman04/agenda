import 'dart:async';

import 'package:agenda/config/theme/agenda_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Height of every key. The width is a third of the keypad.
const double keypadKeyHeight = 66;

const _shape = RoundedRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(26)),
);

/// A 0-9 key: `cs.surfaceContainerHighest` fill, large
/// digit, selection haptic. Disabled (cooldown) keys use the M3 disabled
/// colors: label at 38% and fill at 12% of `cs.onSurface`.
class DigitKey extends StatelessWidget {
  const DigitKey({
    required this.digit,
    required this.onTap,
    this.enabled = true,
    super.key,
  });

  final int digit;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final label = enabled ? cs.onSurface : cs.onSurface.withValues(alpha: .38);
    final fill =
        enabled
            ? cs.surfaceContainerHighest
            : cs.onSurface.withValues(alpha: .12);
    return Semantics(
      container: true,
      button: true,
      enabled: enabled,
      label: '$digit',
      child: SizedBox(
        height: keypadKeyHeight,
        child: Material(
          shape: _shape,
          color: fill,
          child: InkWell(
            customBorder: _shape,
            onTap: enabled ? _tap : null,
            child: Center(
              child: ExcludeSemantics(
                child: Text(
                  '$digit',
                  style: agendaNumbers(
                    TextStyle(fontSize: 26, color: label),
                  ).copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _tap() {
    unawaited(HapticFeedback.selectionClick());
    onTap();
  }
}

/// A transparent icon key with a tooltip (backspace, biometrics).
/// Null [onTap] disables it.
class KeypadIconKey extends StatelessWidget {
  const KeypadIconKey({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.onTap,
    this.onLongPress,
    this.size = 24,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// Icon size; the target is the whole key.
  final double size;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    // The container sits outside the Tooltip so the tooltip text names this
    // node for screen readers.
    return Semantics(
      container: true,
      button: true,
      enabled: enabled,
      child: Tooltip(
        message: tooltip,
        child: SizedBox(
          width: double.infinity,
          height: keypadKeyHeight,
          child: InkWell(
            customBorder: _shape,
            onTap: onTap,
            onLongPress: onLongPress,
            child: Icon(
              icon,
              size: size,
              color: enabled ? color : color.withValues(alpha: .38),
            ),
          ),
        ),
      ),
    );
  }
}
