import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:flutter/material.dart';

/// Corner radii: the bigger the thing, the rounder it is.
abstract final class AgendaRadii {
  static const double hero = 38;
  static const double block = 28;
  static const double card = 22;
  static const double field = 18;
}

/// The one place where colours, type and shapes become Flutter themes.
///
/// `ColorScheme.primary` is the accent for text and icons on a surface; the
/// brand blue as a fill is [AgendaColors.fill].
abstract final class AgendaTheme {
  static final ThemeData light = _build(_lightScheme, AgendaColors.light);
  static final ThemeData dark = _build(_darkScheme, AgendaColors.dark);

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF0357DB),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD5E4FF),
    onPrimaryContainer: _ink,
    secondary: Color(0xFF46597D),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFD5E4FF),
    onSecondaryContainer: _ink,
    tertiaryContainer: Color(0xFFA5ECCE),
    onTertiaryContainer: _ink,
    error: Color(0xFFBF2F2F),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF5C0F0F),
    surface: Color(0xFFE9F1FF),
    onSurface: _ink,
    onSurfaceVariant: Color(0xFF46597D),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFFFFFFF),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceContainerHigh: Color(0xFFFFFFFF),
    surfaceContainerHighest: Color(0xFFD5E4FF),
    outline: Color(0xFF46597D),
    outlineVariant: Color(0xFFC3D7FA),
    inverseSurface: _ink,
    onInverseSurface: Color(0xFFE9F1FF),
    inversePrimary: Color(0xFF86B4FF),
  );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF86B4FF),
    onPrimary: _ink,
    primaryContainer: Color(0xFF1C3260),
    onPrimaryContainer: _paper,
    secondary: Color(0xFFA3B6D9),
    onSecondary: _ink,
    secondaryContainer: Color(0xFF1C3260),
    onSecondaryContainer: _paper,
    tertiaryContainer: Color(0xFFA5ECCE),
    onTertiaryContainer: _ink,
    error: Color(0xFFFF9A92),
    onError: _ink,
    errorContainer: Color(0xFF6E1F1F),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: Color(0xFF071229),
    onSurface: _paper,
    onSurfaceVariant: Color(0xFFA3B6D9),
    surfaceContainerLowest: Color(0xFF071229),
    surfaceContainerLow: Color(0xFF10203F),
    surfaceContainer: Color(0xFF10203F),
    surfaceContainerHigh: Color(0xFF10203F),
    surfaceContainerHighest: Color(0xFF1C3260),
    outline: Color(0xFFA3B6D9),
    outlineVariant: Color(0xFF27406F),
    inverseSurface: _paper,
    onInverseSurface: Color(0xFF071229),
    inversePrimary: Color(0xFF0357DB),
  );

  static const Color _ink = Color(0xFF04183D);
  static const Color _paper = Color(0xFFEEF4FF);

  static ThemeData _build(ColorScheme cs, AgendaColors colors) {
    const pill = StadiumBorder();
    RoundedRectangleBorder round(double radius) =>
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
    return ThemeData(
      colorScheme: cs,
      fontFamily: AgendaFonts.text,
      textTheme: agendaTextTheme,
      scaffoldBackgroundColor: cs.surface,
      extensions: [colors],
      appBarTheme: AppBarTheme(
        backgroundColor: cs.surface,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(elevation: 0, shape: round(AgendaRadii.card)),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.fill,
          foregroundColor: colors.onFill,
          minimumSize: const Size(64, 56),
          shape: pill,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colors.fill,
        foregroundColor: colors.onFill,
        elevation: 0,
        shape: round(20),
      ),
      dialogTheme: DialogThemeData(shape: round(32)),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cs.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
      ),
      chipTheme: const ChipThemeData(shape: pill),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cs.surfaceContainer,
        indicatorColor: cs.surfaceContainerHighest,
      ),
    );
  }
}
