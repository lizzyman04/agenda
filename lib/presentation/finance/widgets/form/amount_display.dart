import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/core/utils/amount_parser.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/finance/widgets/form/typed_amount.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// The amount typed on the number pad, in large figures.
class AmountDisplay extends StatelessWidget {
  const AmountDisplay({required this.text, super.key});

  /// As `typeAmountKey` writes it.
  final String text;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final after = currencyIsAfter(context);
    final symbol = Text(
      currencySymbolOf(context),
      style: theme.textTheme.titleMedium,
    );
    final missing = parseAmountCentsOrNull(text) == null;
    return FormField<String>(
      validator: (_) => missing ? l10n.errorAmountRequired : null,
      builder:
          (field) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                Semantics(
                  label: l10n.fieldAmount,
                  liveRegion: true,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      spacing: 8,
                      children: [
                        if (!after) symbol,
                        Text(
                          readTypedAmount(text, l10n.localeName),
                          style: agendaNumbers(
                            TextStyle(
                              fontSize: 52,
                              height: 1.1,
                              color:
                                  text.isEmpty
                                      ? cs.onSurfaceVariant
                                      : cs.onSurface,
                            ),
                          ).copyWith(fontWeight: FontWeight.w600),
                        ),
                        if (after) symbol,
                      ],
                    ),
                  ),
                ),
                if (field.errorText case final error? when missing)
                  Text(
                    error,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: cs.error,
                    ),
                  ),
              ],
            ),
          ),
    );
  }
}
