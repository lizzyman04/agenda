import 'package:agenda/domain/finance/category/transaction_category.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// One category in the spending charts.
typedef SpendingSlice = ({String name, int cents, Color color});

/// Checked for colour blindness in this order, on the card of each mode. Four
/// of the light ones are pale on white, so names always go with the colours.
const _light = [
  Color(0xFF0366FF),
  Color(0xFFF47230),
  Color(0xFF00B894),
  Color(0xFFF2A600),
  Color(0xFFEE7FAC),
  Color(0xFF008A17),
  Color(0xFF6A4CE2),
  Color(0xFFEC4647),
];

const _dark = [
  Color(0xFF338CED),
  Color(0xFFE76624),
  Color(0xFF00A888),
  Color(0xFFD28E05),
  Color(0xFFE24D8B),
  Color(0xFF0AAC23),
  Color(0xFF9887EF),
  Color(0xFFEB6263),
];

/// The month's spending, highest first, for both charts.
///
/// No colour repeats: with more categories than colours, the smallest ones
/// are added up as "other", in grey.
List<SpendingSlice> spendingSlices(
  BuildContext context,
  Map<int, int> categorySpend,
  List<TransactionCategory> categories,
  Locale locale,
) {
  final scheme = Theme.of(context).colorScheme;
  final palette = scheme.brightness == Brightness.dark ? _dark : _light;
  final sorted =
      categorySpend.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
  final fits = sorted.length <= palette.length;
  final shown = fits ? sorted : sorted.sublist(0, palette.length - 1);

  // By id, so a category tends to keep its colour from month to month.
  final colors = <int, Color>{};
  for (final id in shown.map((e) => e.key).toList()..sort()) {
    var slot = id % palette.length;
    while (colors.containsValue(palette[slot])) {
      slot = (slot + 1) % palette.length;
    }
    colors[id] = palette[slot];
  }
  final names = {
    for (final c in categories) c.id: c.nameIn(locale.languageCode),
  };
  return [
    for (final MapEntry(key: id, value: cents) in shown)
      (name: names[id] ?? '#$id', cents: cents, color: colors[id]!),
    if (!fits)
      (
        name: AppLocalizations.of(context).spendingOther,
        cents: sorted
            .skip(shown.length)
            .fold(0, (sum, entry) => sum + entry.value),
        color: scheme.outline,
      ),
  ];
}
