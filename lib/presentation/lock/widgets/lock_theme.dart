import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:flutter/material.dart';

/// The colours of the lock and PIN pages: white on the brand blue, the same
/// in light and dark mode.
///
/// Wrong entries are said in words, in white: red cannot be read on the blue.
ThemeData lockTheme(ThemeData base) {
  final colors = base.extension<AgendaColors>() ?? AgendaColors.light;
  const ink = Colors.white;
  final key = Color.alphaBlend(ink.withValues(alpha: 0.14), colors.fill);
  return base.copyWith(
    scaffoldBackgroundColor: colors.fill,
    textTheme: base.textTheme.apply(bodyColor: ink, displayColor: ink),
    appBarTheme: base.appBarTheme.copyWith(
      backgroundColor: colors.fill,
      foregroundColor: ink,
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ink,
        minimumSize: const Size(64, 48),
      ),
    ),
    colorScheme: base.colorScheme.copyWith(
      surface: colors.fill,
      onSurface: ink,
      onSurfaceVariant: ink,
      outline: ink,
      surfaceContainerHighest: key,
      primary: colors.sun,
      onPrimary: colors.onBlock,
      error: ink,
      onError: colors.fill,
    ),
  );
}
