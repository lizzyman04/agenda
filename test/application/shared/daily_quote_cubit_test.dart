import 'package:agenda/application/shared/daily_quote/daily_quote_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<DailyQuoteCubit> _cubit([Map<String, Object> stored = const {}]) async {
  SharedPreferences.setMockInitialValues(stored);
  return DailyQuoteCubit(await SharedPreferences.getInstance());
}

void main() {
  test('is on and due until shown, then again the next day', () async {
    final cubit = await _cubit();
    final monday = DateTime(2027, 1, 4, 9);
    expect(cubit.isDue(monday), isTrue);
    await cubit.markShown(monday);
    expect(cubit.isDue(monday), isFalse);
    expect(cubit.isDue(DateTime(2027, 1, 4, 23)), isFalse);
    expect(cubit.isDue(DateTime(2027, 1, 5, 4, 59)), isFalse);
    expect(cubit.isDue(DateTime(2027, 1, 5, 5)), isTrue);
  });

  test('switched off it is never due, also after a restart', () async {
    final cubit = await _cubit();
    await cubit.setEnabled(enabled: false);
    final next = DailyQuoteCubit(await SharedPreferences.getInstance());
    expect(next.state, isFalse);
    expect(next.isDue(DateTime(2027)), isFalse);
  });

  test('a broken stored value counts as on and not shown', () async {
    final cubit = await _cubit({
      'daily_quote_enabled': 'x',
      'daily_quote_shown_on': 3,
    });
    expect(cubit.isDue(DateTime(2027)), isTrue);
  });
}
