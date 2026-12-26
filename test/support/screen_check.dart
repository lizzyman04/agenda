import 'package:flutter_test/flutter_test.dart';

/// What makes the screen hard to tap, to hear with a screen reader or to
/// read: every problem at once, each starting with [name].
///
/// Load the app fonts first, or the contrast is measured on the test font.
Future<List<String>> screenProblems(WidgetTester tester, String name) async => [
  for (final guideline in [
    androidTapTargetGuideline,
    labeledTapTargetGuideline,
    textContrastGuideline,
  ])
    if (await guideline.evaluate(tester) case Evaluation(
      passed: false,
      :final reason,
    ))
      '$name: ${reason ?? guideline.description}',
];
