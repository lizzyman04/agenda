import 'package:agenda/presentation/today/widgets/moment_quote.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _pt = Locale('pt', 'BR');

String _at(int day, int hour) =>
    MomentQuote.textFor(DateTime(2027, 1, day, hour), _pt);

void main() {
  test('stays the same inside a part of the day', () {
    expect(_at(4, 5), _at(4, 11));
    expect(_at(4, 12), _at(4, 17));
  });

  test('changes morning, afternoon and evening', () {
    expect({_at(4, 9), _at(4, 14), _at(4, 20)}, hasLength(3));
  });

  test('a month of days shows no quote twice', () {
    final seen = [
      for (var day = 1; day <= 31; day++)
        for (final hour in [9, 14, 20]) _at(day, hour),
    ];
    expect(seen.toSet(), hasLength(seen.length));
  });

  test('follows the language', () {
    final now = DateTime(2027, 1, 4, 9);
    expect(
      MomentQuote.textFor(now, const Locale('en')),
      isNot(MomentQuote.textFor(now, _pt)),
    );
  });
}
