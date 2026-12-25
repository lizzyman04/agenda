import 'package:agenda/core/utils/amount_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('parseAmountCentsOrNull', () {
    const accepted = {
      '12,50': 1250,
      '12.50': 1250,
      '12,5': 1250,
      '12,': 1200,
      ',50': 50,
      '1250': 125000,
      '1.250': 125000,
      '1,250': 125000,
      '1.250,50': 125050,
      '1,250.50': 125050,
      '1 250,50': 125050,
      '1.250.000': 125000000,
      '1,250,000.05': 125000005,
      'MT 99,90': 9990,
      '-5': 500,
    };
    for (final MapEntry(key: text, value: cents) in accepted.entries) {
      test('"$text" is $cents cents', () {
        expect(parseAmountCentsOrNull(text), cents);
      });
    }

    for (final text in [
      '', '0', '0,00', 'abc', ',', '0.125', '1.250,505', '1.2.3', '1250.500',
      '12.50.00', '1.250.50', '99999999999999999999',
    ]) {
      test('"$text" is refused', () {
        expect(parseAmountCentsOrNull(text), isNull);
      });
    }

    test('reads back what the forms are filled with', () {
      for (final cents in [1, 99, 1250, 125050, 987654321]) {
        expect(parseAmountCentsOrNull(formatCentsForInput(cents)), cents);
      }
    });
  });

  group('formatCentsForInput', () {
    test('1250 returns "12,50"', () {
      expect(formatCentsForInput(1250), equals('12,50'));
    });

    test('0 returns "" (matches the existing cents > 0 ternary pattern)', () {
      expect(formatCentsForInput(0), equals(''));
    });
  });
}
