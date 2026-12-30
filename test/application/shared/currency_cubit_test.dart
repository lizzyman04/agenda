import 'package:agenda/application/shared/currency/currency_cubit.dart';
import 'package:agenda/core/constants/currencies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<CurrencyCubit> _cubit(Map<String, Object> stored) async {
  SharedPreferences.setMockInitialValues(stored);
  return CurrencyCubit(await SharedPreferences.getInstance());
}

void main() {
  const cases = <(Map<String, Object>, String)>[
    ({}, 'MZN'),
    ({'currency': 'EUR'}, 'EUR'),
    ({'currency': 'nope'}, 'MZN'),
    ({'currency': 3}, 'MZN'),
  ];
  for (final (stored, code) in cases) {
    test('$stored starts with $code', () async {
      expect((await _cubit(stored)).state.code, code);
    });
  }

  test('the choice survives a restart', () async {
    final cubit = await _cubit({});
    await cubit.choose(Currencies.byCode('AOA'));
    final next = CurrencyCubit(await SharedPreferences.getInstance());
    expect(next.state.symbol, 'Kz');
  });

  test('how it is written and its side survive a restart', () async {
    final cubit = await _cubit({});
    expect((cubit.state.symbol, cubit.state.after), ('MT', false));
    await cubit.showCode(asCode: true);
    await cubit.placeAfter(after: true);
    await cubit.choose(Currencies.byCode('MZN'));
    final next = CurrencyCubit(await SharedPreferences.getInstance());
    expect((next.state.symbol, next.state.after), ('MZN', true));
  });

  test('codes are unique ISO codes and nothing is empty', () {
    final codes = Currencies.all.map((c) => c.code).toList();
    expect(codes.toSet(), hasLength(codes.length));
    for (final c in Currencies.all) {
      expect(c.code, matches(RegExp(r'^[A-Z]{3}$')));
      expect(c.symbol, isNotEmpty);
      expect(c.nameIn('pt'), isNotEmpty);
      expect(c.nameIn('en'), isNotEmpty);
      // A right-to-left symbol would reorder the digits of the amount.
      expect(c.symbol, isNot(matches(RegExp('[\u0590-\u08FF\uFB1D-\uFEFC]'))));
    }
  });

  test('search ignores case and accents', () {
    final euro = Currencies.byCode('EUR');
    final kwanza = Currencies.byCode('AOA');
    expect(euro.matches(' eur '), isTrue);
    expect(kwanza.matches('ANGOLANO'), isTrue);
    expect(Currencies.byCode('STN').matches('sao'), isTrue);
    expect(euro.matches('kwanza'), isFalse);
    expect(euro.matches(''), isTrue);
  });
}
