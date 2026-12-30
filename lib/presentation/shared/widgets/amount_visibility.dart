import 'package:agenda/core/constants/currencies.dart';
import 'package:agenda/core/utils/amount_formatter.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Tells the widgets below how to show amounts: the currency, and whether
/// they are hidden (UX-08).
class AmountVisibility extends InheritedWidget {
  const AmountVisibility({
    required this.hidden,
    required this.currencySymbol,
    required this.onToggle,
    required super.child,
    this.currencyAfter = false,
    super.key,
  });

  final bool hidden;
  final String currencySymbol;

  /// Whether the currency comes after the amount.
  final bool currencyAfter;
  final VoidCallback onToggle;

  static AmountVisibility? _of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AmountVisibility>();

  @override
  bool updateShouldNotify(AmountVisibility oldWidget) =>
      hidden != oldWidget.hidden ||
      currencySymbol != oldWidget.currencySymbol ||
      currencyAfter != oldWidget.currencyAfter;
}

/// [amountCents] as text for the screen, or dots while amounts are hidden.
///
/// Presentation code must use this and never `formatAmount`; a test checks.
/// The dots are always five, so their number says nothing about the amount.
String shownAmount(BuildContext context, int amountCents, Locale locale) {
  final display = AmountVisibility._of(context);
  final symbol = display?.currencySymbol ?? Currencies.fallback.symbol;
  final after = display?.currencyAfter ?? false;
  return display?.hidden ?? false
      ? joinCurrency('•••••', symbol, after: after)
      : formatAmount(amountCents, symbol, locale, symbolAfter: after);
}

/// An amount that is nobody's, to show what a setting does.
String exampleAmount(Locale locale, String symbol, {required bool after}) =>
    formatAmount(135000, symbol, locale, symbolAfter: after);

/// The symbol of the chosen currency.
String currencySymbolOf(BuildContext context) =>
    AmountVisibility._of(context)?.currencySymbol ??
    Currencies.fallback.symbol;

/// Whether the currency comes after the amount.
bool currencyIsAfter(BuildContext context) =>
    AmountVisibility._of(context)?.currencyAfter ?? false;

/// The eye that hides or shows every amount in the app.
class HideAmountsButton extends StatelessWidget {
  const HideAmountsButton({super.key});

  @override
  Widget build(BuildContext context) {
    final visibility = AmountVisibility._of(context);
    if (visibility == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return IconButton(
      icon: Icon(
        visibility.hidden
            ? Icons.visibility_off_outlined
            : Icons.visibility_outlined,
      ),
      tooltip: visibility.hidden ? l10n.showAmounts : l10n.hideAmounts,
      onPressed: visibility.onToggle,
    );
  }
}
