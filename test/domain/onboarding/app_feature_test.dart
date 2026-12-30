import 'package:agenda/domain/onboarding/app_feature.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the first unused feature comes first', () {
    expect(nextFeature(used: {}, introduced: []), AppFeature.calendar);
    expect(
      nextFeature(used: {AppFeature.calendar}, introduced: []),
      AppFeature.recurringTask,
    );
  });

  test('one already introduced waits until the others had their turn', () {
    expect(
      nextFeature(used: {}, introduced: [AppFeature.calendar]),
      AppFeature.recurringTask,
    );
    final all = [...AppFeature.values.reversed];
    expect(nextFeature(used: {}, introduced: all), all.first);
    expect(nextFeature(used: {all.first}, introduced: all), all[1]);
  });

  test('nothing is left once every feature was used', () {
    expect(
      nextFeature(used: AppFeature.values.toSet(), introduced: []),
      isNull,
    );
  });
}
