import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Formats an amount stored as integer cents into a display string.
///
/// The format follows the user's locale (D-18):
/// - PT: `MT 1.250,00` (period as thousands separator, comma as decimal)
/// - EN: `MT 1,250.00` (comma as thousands separator, period as decimal)
///
/// [amountCents] is divided by 100.0 for display only — the double value
/// is never stored. The symbol comes before the amount, or after it
/// with [symbolAfter].
///
/// Example:
/// ```dart
/// formatAmount(125000, 'MT', const Locale('pt', 'BR')); // 'MT 1.250,00'
/// formatAmount(125000, 'MT', const Locale('en'));        // 'MT 1,250.00'
/// ```
String formatAmount(
  int amountCents,
  String currencySymbol,
  Locale locale, {
  bool symbolAfter = false,
}) {
  final amount = amountCents / 100.0;
  final formatter = NumberFormat.currency(
    locale: locale.toString(),
    symbol: '',
    decimalDigits: 2,
  );
  return joinCurrency(
    // Some locales part the minus sign from the number.
    formatter.format(amount).trim().replaceFirst(RegExp(r'^-\s+'), '-'),
    currencySymbol,
    after: symbolAfter,
  );
}

/// [amount] with [symbol] before or [after] it.
String joinCurrency(String amount, String symbol, {required bool after}) =>
    after ? '$amount $symbol' : '$symbol $amount';
