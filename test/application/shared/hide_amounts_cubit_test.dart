import 'package:agenda/application/shared/hide_amounts/hide_amounts_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<HideAmountsCubit> _cubit(Map<String, Object> stored) async {
  SharedPreferences.setMockInitialValues(stored);
  return HideAmountsCubit(await SharedPreferences.getInstance());
}

void main() {
  const cases = <(Map<String, Object>, bool)>[
    ({}, false),
    ({'hide_amounts': true}, true),
    ({'hide_amounts': false}, false),
    ({'hide_amounts': 'yes'}, false),
  ];
  for (final (stored, expected) in cases) {
    test('$stored starts hidden: $expected', () async {
      expect((await _cubit(stored)).state, expected);
    });
  }

  test('the choice survives a restart', () async {
    final cubit = await _cubit({});
    await cubit.toggle();
    expect(cubit.state, isTrue);
    final next = HideAmountsCubit(await SharedPreferences.getInstance());
    expect(next.state, isTrue);
  });

  test('two quick taps end where they began', () async {
    final cubit = await _cubit({});
    await Future.wait([cubit.toggle(), cubit.toggle()]);
    expect(cubit.state, isFalse);
    final next = HideAmountsCubit(await SharedPreferences.getInstance());
    expect(next.state, isFalse);
  });
}
