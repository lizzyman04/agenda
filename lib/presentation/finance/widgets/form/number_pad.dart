import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/form/typed_amount.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

/// Digits, the decimal mark and erase. Holding erase clears the amount.
class NumberPad extends StatelessWidget {
  const NumberPad({required this.text, required this.onChanged, super.key});

  final String text;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final mark =
        NumberFormat.decimalPattern(l10n.localeName).symbols.DECIMAL_SEP;
    Widget key(String value) => _Key(
      onTap: () => onChanged(typeAmountKey(text, value)),
      child: Text(value == decimalKey ? mark : value),
    );
    return Column(
      spacing: 6,
      children: [
        for (final row in ['123', '456', '789'])
          Row(spacing: 6, children: [for (final d in row.split('')) key(d)]),
        Row(
          spacing: 6,
          children: [
            key(decimalKey),
            key('0'),
            _Key(
              label: l10n.amountErase,
              onTap: () => onChanged(eraseAmountKey(text)),
              onLongPress: () => onChanged(''),
              child: const Icon(Icons.backspace_outlined),
            ),
          ],
        ),
      ],
    );
  }
}

class _Key extends StatelessWidget {
  const _Key({
    required this.child,
    required this.onTap,
    this.label,
    this.onLongPress,
  });

  final Widget child;
  final VoidCallback onTap;
  final String? label;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    // Shorter keys leave room for the fields on a small screen.
    final small = MediaQuery.sizeOf(context).height < 640;
    return Expanded(
      child: Semantics(
        button: true,
        label: label,
        child: Material(
          color: cs.surfaceContainerLow,
          borderRadius: BorderRadius.circular(22),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              HapticFeedback.selectionClick().ignore();
              onTap();
            },
            onLongPress: onLongPress,
            child: SizedBox(
              height: small ? 48 : 56,
              child: Center(
                child: DefaultTextStyle(
                  style: agendaNumbers(
                    TextStyle(fontSize: 23, color: cs.onSurface),
                  ).copyWith(fontWeight: FontWeight.w600),
                  child: MediaQuery.withClampedTextScaling(
                    maxScaleFactor: 1.4,
                    child: child,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
