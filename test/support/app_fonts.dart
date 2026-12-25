import 'dart:io';

import 'package:flutter/services.dart';

/// Loads the bundled fonts, so a layout test measures the real text instead
/// of the wide test font.
Future<void> loadAppFonts() async {
  const families = {
    'Bricolage Grotesque': [
      'BricolageGrotesque-400',
      'BricolageGrotesque-500',
      'BricolageGrotesque-600',
      'BricolageGrotesque-700',
    ],
    'Bricolage Grotesque Display': ['BricolageGrotesqueDisplay-700'],
    'Geist Mono': ['GeistMono-500', 'GeistMono-600'],
  };
  for (final MapEntry(key: family, value: files) in families.entries) {
    final loader = FontLoader(family);
    for (final file in files) {
      final bytes = File('assets/fonts/$file.ttf').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }
}
