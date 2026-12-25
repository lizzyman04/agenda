// The AGENDA theme: readable colour pairs in both modes, the design tokens it
// is built from, and fonts that ship with the app.

import 'dart:io';

import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

double _contrast(Color a, Color b) {
  final (x, y) = (a.computeLuminance(), b.computeLuminance());
  final (hi, lo) = x > y ? (x, y) : (y, x);
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  for (final theme in [AgendaTheme.light, AgendaTheme.dark]) {
    final cs = theme.colorScheme;
    final c = theme.extension<AgendaColors>()!;
    group(theme.brightness.name, () {
      final pairs = <String, (Color, Color)>{
        'text on page': (cs.onSurface, cs.surface),
        'text on card': (cs.onSurface, cs.surfaceContainerLow),
        'quiet text on page': (cs.onSurfaceVariant, cs.surface),
        'quiet text on card': (cs.onSurfaceVariant, cs.surfaceContainerLow),
        'accent on page': (cs.primary, cs.surface),
        'accent on card': (cs.primary, cs.surfaceContainerLow),
        'on primary': (cs.onPrimary, cs.primary),
        'on fill': (c.onFill, c.fill),
        'on error': (cs.onError, cs.error),
        'on error container': (cs.onErrorContainer, cs.errorContainer),
        'on sun': (c.onBlock, c.sun),
        'on mint': (c.onBlock, c.mint),
        'on coral': (c.onBlock, c.coral),
        for (final (name, color) in [
          ('ok', c.ok),
          ('warn', c.warn),
          ('bad', c.bad),
        ]) ...{
          '$name on page': (color, cs.surface),
          '$name on card': (color, cs.surfaceContainerLow),
        },
      };
      for (final MapEntry(key: name, value: (fg, bg)) in pairs.entries) {
        test('$name has a contrast of 4.5 or more', () {
          expect(_contrast(fg, bg), greaterThanOrEqualTo(4.5));
        });
      }
    });
  }

  test('the colours are the design tokens', () {
    final css = File('.planning/sketches/themes/agenda.css').readAsStringSync();
    final modes = css.split('.t.dark');
    void check(String source, String token, Color color) {
      final value = RegExp('--$token:#([0-9a-f]+)').firstMatch(source)![1]!;
      final hex = value.length == 3
          ? value.split('').map((d) => '$d$d').join()
          : value;
      expect(
        color.toARGB32().toRadixString(16),
        'ff$hex',
        reason: '--$token',
      );
    }

    for (final (theme, source) in [
      (AgendaTheme.light, modes[0]),
      (AgendaTheme.dark, modes[1]),
    ]) {
      final cs = theme.colorScheme;
      final c = theme.extension<AgendaColors>()!;
      check(source, 'bg', cs.surface);
      check(source, 'surface', cs.surfaceContainerLow);
      check(source, 'surface2', cs.surfaceContainerHighest);
      check(source, 'line', cs.outlineVariant);
      check(source, 'ink', cs.onSurface);
      check(source, 'mute', cs.onSurfaceVariant);
      check(source, 'acc', cs.primary);
      check(source, 'ok', c.ok);
      check(source, 'warn', c.warn);
      check(source, 'bad', c.bad);
      check(modes[0], 'pri', c.fill);
      check(modes[0], 'sun', c.sun);
      check(modes[0], 'mint', c.mint);
      check(modes[0], 'coral', c.coral);
      check(modes[0], 'onblock', c.onBlock);
    }
  });

  test('every family and font file is declared and bundled', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final family in [
      AgendaFonts.text,
      AgendaFonts.display,
      AgendaFonts.mono,
    ]) {
      expect(pubspec, contains('- family: $family\n'));
    }
    final assets = RegExp(r'asset: (\S+)').allMatches(pubspec);
    expect(assets, hasLength(7));
    for (final match in assets) {
      expect(File(match[1]!).existsSync(), isTrue, reason: match[1]);
    }
  });
}
