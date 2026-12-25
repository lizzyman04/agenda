import 'package:flutter/material.dart';

/// Font families, bundled in `assets/fonts/`; nothing is ever downloaded.
abstract final class AgendaFonts {
  static const String text = 'Bricolage Grotesque';

  /// The cut for large sizes, one weight (700).
  static const String display = 'Bricolage Grotesque Display';

  /// Amounts and times.
  static const String mono = 'Geist Mono';
}

/// The AGENDA type scale. Colours come from the theme.
const TextTheme agendaTextTheme = TextTheme(
  displaySmall: _display34,
  headlineLarge: _display34,
  headlineMedium: TextStyle(
    fontFamily: AgendaFonts.display,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 1.08,
    letterSpacing: -0.6,
  ),
  headlineSmall: TextStyle(
    fontFamily: AgendaFonts.display,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.12,
    letterSpacing: -0.4,
  ),
  titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
  titleMedium: TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
  ),
  titleSmall: TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  ),
  bodyLarge: TextStyle(fontSize: 16, height: 1.35, letterSpacing: 0),
  bodyMedium: TextStyle(fontSize: 15, height: 1.35, letterSpacing: 0),
  bodySmall: TextStyle(fontSize: 14, height: 1.35, letterSpacing: 0),
  labelLarge: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
  ),
  labelMedium: TextStyle(fontSize: 13, letterSpacing: 0),
  labelSmall: TextStyle(fontSize: 12, letterSpacing: 0),
);

const TextStyle _display34 = TextStyle(
  fontFamily: AgendaFonts.display,
  fontSize: 34,
  fontWeight: FontWeight.w700,
  height: 1.04,
  letterSpacing: -0.8,
);

/// [base] in the monospaced face with even digits, for amounts and times.
TextStyle agendaNumbers(TextStyle base) => base.copyWith(
  fontFamily: AgendaFonts.mono,
  fontFeatures: const [FontFeature.tabularFigures()],
  letterSpacing: -0.03 * (base.fontSize ?? 16),
);
