/// Parses and formats the amounts typed in the finance forms.
library;

// 1.250 or 1,250,000, with an optional decimal part after the other mark.
final RegExp _grouped = RegExp(
  r'^([1-9]\d{0,2}(?:([.,])\d{3})(?:\2\d{3})*)(?:(?!\2)[.,](\d{1,2}))?$',
);

// 1250, 1250,5 or ,50.
final RegExp _plain = RegExp(r'^(\d*)(?:[.,](\d{0,2}))?$');

/// Parses a typed amount into integer cents, or null when it is not a clear
/// amount above zero.
///
/// `,` and `.` both work as the decimal mark, in either language. A mark
/// followed by exactly three digits separates thousands, so `1.250` is one
/// thousand two hundred and fifty. Anything ambiguous, such as `0.125` or
/// `1.250,505`, is refused rather than guessed. Other characters, a minus
/// sign included, are ignored.
///
/// ```dart
/// parseAmountCentsOrNull('12,50');    // 1250
/// parseAmountCentsOrNull('1.250,50'); // 125050
/// parseAmountCentsOrNull('abc');      // null
/// ```
int? parseAmountCentsOrNull(String raw) {
  final text = raw.replaceAll(RegExp('[^0-9.,]'), '');
  final grouped = _grouped.firstMatch(text);
  final match = grouped ?? _plain.firstMatch(text);
  if (match == null) return null;
  final whole = match.group(1)!.replaceAll(RegExp('[.,]'), '');
  final decimals = match.group(grouped == null ? 2 : 3) ?? '';
  final cents = int.tryParse('$whole${decimals.padRight(2, '0')}');
  return cents == null || cents <= 0 ? null : cents;
}

/// Formats integer cents back into the comma-decimal string used to
/// pre-fill an amount input field.
///
/// Returns `''` for `cents <= 0`, matching the `cents > 0 ? ... : ''`
/// ternary pattern used in every form's `initState`.
///
/// Example:
/// ```dart
/// formatCentsForInput(1250); // '12,50'
/// formatCentsForInput(0);    // ''
/// ```
String formatCentsForInput(int cents) {
  if (cents <= 0) {
    return '';
  }
  return (cents / 100).toStringAsFixed(2).replaceAll('.', ',');
}
