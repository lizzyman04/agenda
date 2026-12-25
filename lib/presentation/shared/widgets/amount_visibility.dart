import 'package:agenda/core/utils/amount_formatter.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Tells the widgets below whether amounts are hidden (UX-08).
class AmountVisibility extends InheritedWidget {
  const AmountVisibility({
    required this.hidden,
    required this.onToggle,
    required super.child,
    super.key,
  });

  final bool hidden;
  final VoidCallback onToggle;

  static AmountVisibility? _of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AmountVisibility>();

  @override
  bool updateShouldNotify(AmountVisibility oldWidget) =>
      hidden != oldWidget.hidden;
}

/// [amountCents] as text for the screen, or dots while amounts are hidden.
///
/// Presentation code must use this and never `formatAmount`; a test checks.
/// The dots are always five, so their number says nothing about the amount.
String shownAmount(
  BuildContext context,
  int amountCents,
  String currencySymbol,
  Locale locale,
) =>
    AmountVisibility._of(context)?.hidden ?? false
        ? '$currencySymbol •••••'
        : formatAmount(amountCents, currencySymbol, locale);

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
