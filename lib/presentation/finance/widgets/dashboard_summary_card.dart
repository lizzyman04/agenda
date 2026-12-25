import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// Primary visual anchor of the dashboard Resumo tab.
///
/// Shows the lifetime balance (D-07) in `displaySmall` as the dominant value,
/// with net worth (D-08) below it in `bodyLarge`.
///
/// Pure presentation widget — both amounts are formatted via [shownAmount]
/// and displayed read-only.
class DashboardSummaryCard extends StatelessWidget {
  const DashboardSummaryCard({
    required this.balanceCents,
    required this.netWorthCents,
    required this.currencySymbol,
    required this.locale,
    super.key,
  });

  /// Lifetime balance (D-07) shown as the primary value.
  final int balanceCents;

  /// Net worth (D-08) shown below the balance.
  final int netWorthCents;

  /// Currency symbol prepended to amounts (e.g. 'MT').
  final String currencySymbol;

  /// Locale used by [shownAmount] for separators.
  final Locale locale;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = AgendaColors.of(context);
    final l10n = AppLocalizations.of(context);
    final ink = colors.onFill;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: colors.fill,
        borderRadius: BorderRadius.circular(AgendaRadii.hero),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.currentBalance,
            style: text.bodyLarge?.copyWith(color: ink),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              shownAmount(context, balanceCents, currencySymbol, locale),
              style: agendaNumbers(
                TextStyle(fontSize: 38, color: ink, height: 1.2),
              ).copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              Text(
                l10n.netWorth,
                style: text.bodyMedium?.copyWith(color: ink),
              ),
              Text(
                shownAmount(context, netWorthCents, currencySymbol, locale),
                style: agendaNumbers(text.bodyMedium!.copyWith(color: ink)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
