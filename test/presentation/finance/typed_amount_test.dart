import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/presentation/finance/widgets/form/typed_amount.dart';
import 'package:flutter_test/flutter_test.dart';

String _type(String keys) => keys.split('').fold('', typeAmountKey);

void main() {
  test('the keys only ever make an amount that can be saved', () {
    for (final (keys, text, cents) in [
      ('450', '450', 45000),
      ('1250,5', '1250,5', 125050),
      ('1250,', '1250,', 125000),
      // The third decimal and the second mark are ignored.
      ('1,2,34', '1,23', 123),
      (',5', '0,5', 50),
      ('007', '7', 700),
      ('1234567890', '123456789', 12345678900),
    ]) {
      expect(_type(keys), text, reason: keys);
      expect(parseAmountCentsOrNull(text), cents, reason: keys);
    }
    expect(parseAmountCentsOrNull(_type('0,00')), isNull);
    expect(eraseAmountKey('1,2'), '1,');
    expect(eraseAmountKey(''), '');
  });

  test('it reads as an amount of the language', () {
    expect(readTypedAmount('', 'pt_BR'), '0');
    expect(readTypedAmount('1250,5', 'pt_BR'), '1.250,5');
    expect(readTypedAmount('1250,', 'en'), '1,250.');
  });
}
