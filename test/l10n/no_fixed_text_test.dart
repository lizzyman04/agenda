import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Text on screen comes from the ARB files. This catches the usual slips:
/// an accented word, or a phrase given straight to a label.
void main() {
  test('widgets hold no fixed text', () {
    final accented = RegExp("'[^']*[à-üÀ-Ü][^']*'");
    final label = RegExp(
      r"(Text\(|title: |label: |labelText: |hintText: |tooltip: )'[A-Z][a-z]{2}",
    );
    final found = <String>[];
    for (final file in Directory('lib/presentation')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))) {
      final lines = file.readAsLinesSync();
      for (final (i, line) in lines.indexed) {
        if (line.trimLeft().startsWith('//')) continue;
        // The name of a language is the same in every language, and the GTD
        // guide reads what the user typed.
        if (line.contains('_portugueseLabel') || line.contains('contains(')) {
          continue;
        }
        if (accented.hasMatch(line) || label.hasMatch(line)) {
          found.add('${file.path}:${i + 1} ${line.trim()}');
        }
      }
    }
    expect(found, isEmpty);
  });
}
