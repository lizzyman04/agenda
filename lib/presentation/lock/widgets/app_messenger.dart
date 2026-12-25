import 'package:flutter/material.dart';

/// The app's [ScaffoldMessengerState], seen from inside the lock layer.
///
/// The lock layer has its own messenger, so the nearest one would show a
/// SnackBar on the fading lock screen. This returns the next one above it,
/// or the nearest when there is no other.
ScaffoldMessengerState appMessengerOf(BuildContext context) {
  final nearest = ScaffoldMessenger.of(context);
  return nearest.context.findAncestorStateOfType<ScaffoldMessengerState>() ??
      nearest;
}
