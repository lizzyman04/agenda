import 'package:flutter/material.dart';

/// The AGENDA colours that `ColorScheme` has no name for.
///
/// Source: `.planning/sketches/themes/agenda.css`. [sun], [mint] and [coral]
/// are decorative fills and always carry [onBlock]. Only [ok], [warn] and
/// [bad] say something about status, next to words that say the same.
@immutable
final class AgendaColors extends ThemeExtension<AgendaColors> {
  const AgendaColors({
    required this.fill,
    required this.onFill,
    required this.sun,
    required this.mint,
    required this.coral,
    required this.onBlock,
    required this.ok,
    required this.warn,
    required this.bad,
  });

  static const AgendaColors light = AgendaColors(
    fill: Color(0xFF0366FF),
    onFill: Color(0xFFFFFFFF),
    sun: Color(0xFFFFD04A),
    mint: Color(0xFFA5ECCE),
    coral: Color(0xFFFFAB93),
    onBlock: Color(0xFF04183D),
    ok: Color(0xFF0B7A53),
    warn: Color(0xFF8F5A00),
    bad: Color(0xFFBF2F2F),
  );

  static const AgendaColors dark = AgendaColors(
    fill: Color(0xFF0366FF),
    onFill: Color(0xFFFFFFFF),
    sun: Color(0xFFFFD04A),
    mint: Color(0xFFA5ECCE),
    coral: Color(0xFFFFAB93),
    onBlock: Color(0xFF04183D),
    ok: Color(0xFF6FDCB0),
    warn: Color(0xFFFFC65C),
    bad: Color(0xFFFF9A92),
  );

  /// The colours of the current theme. Without the AGENDA theme (a bare
  /// `MaterialApp` in a test) they follow the brightness.
  static AgendaColors of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<AgendaColors>() ??
        (theme.brightness == Brightness.dark ? dark : light);
  }

  /// The brand blue as a fill, the same in both modes. For blue text and
  /// icons on a surface use `ColorScheme.primary`.
  final Color fill;
  final Color onFill;

  final Color sun;
  final Color mint;
  final Color coral;

  /// Text and icons on [sun], [mint] and [coral].
  final Color onBlock;

  /// Income, completed, within budget.
  final Color ok;

  /// Close to a limit.
  final Color warn;

  /// Expense, overdue, over a limit.
  final Color bad;

  @override
  AgendaColors copyWith({
    Color? fill,
    Color? onFill,
    Color? sun,
    Color? mint,
    Color? coral,
    Color? onBlock,
    Color? ok,
    Color? warn,
    Color? bad,
  }) => AgendaColors(
    fill: fill ?? this.fill,
    onFill: onFill ?? this.onFill,
    sun: sun ?? this.sun,
    mint: mint ?? this.mint,
    coral: coral ?? this.coral,
    onBlock: onBlock ?? this.onBlock,
    ok: ok ?? this.ok,
    warn: warn ?? this.warn,
    bad: bad ?? this.bad,
  );

  @override
  AgendaColors lerp(AgendaColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AgendaColors(
      fill: mix(fill, other.fill),
      onFill: mix(onFill, other.onFill),
      sun: mix(sun, other.sun),
      mint: mix(mint, other.mint),
      coral: mix(coral, other.coral),
      onBlock: mix(onBlock, other.onBlock),
      ok: mix(ok, other.ok),
      warn: mix(warn, other.warn),
      bad: mix(bad, other.bad),
    );
  }
}
