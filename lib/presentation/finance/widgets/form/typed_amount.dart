import 'package:intl/intl.dart';

/// The key of the decimal mark, whatever the language shows.
const String decimalKey = ',';

const _maxWhole = 9;
const _maxDecimals = 2;

/// [text] after a tap on [key], a digit or [decimalKey].
///
/// A tap that would not make an amount changes nothing.
String typeAmountKey(String text, String key) {
  final [whole, ...decimals] = text.split(decimalKey);
  if (key == decimalKey) {
    if (decimals.isNotEmpty) return text;
    return '${whole.isEmpty ? '0' : whole}$decimalKey';
  }
  if (decimals.isNotEmpty) {
    return decimals.single.length < _maxDecimals ? '$text$key' : text;
  }
  if (whole == '0') return key;
  return whole.length < _maxWhole ? '$text$key' : text;
}

/// [text] without its last character.
String eraseAmountKey(String text) =>
    text.isEmpty ? text : text.substring(0, text.length - 1);

/// [text] with the marks of the language: `1250,5` reads `1.250,5` or
/// `1,250.5`.
String readTypedAmount(String text, String localeName) {
  final format = NumberFormat.decimalPattern(localeName);
  final [whole, ...decimals] = text.split(decimalKey);
  final number = format.format(int.tryParse(whole) ?? 0);
  return decimals.isEmpty
      ? number
      : '$number${format.symbols.DECIMAL_SEP}${decimals.single}';
}
