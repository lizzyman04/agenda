import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/domain/finance/recurring/month_estimate.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:flutter/material.dart';

/// Primary visual anchor of the dashboard Resumo tab.
///
/// Shows the lifetime balance (D-07) in `displaySmall` as the dominant value,
/// with net worth (D-08) below it in `bodyLarge`.
///
/// Pure presentation widget — both amounts are formatted via [shownAmount]
/// and shown; a tap opens the wallets.
class DashboardSummaryCard extends StatelessWidget {
  const DashboardSummaryCard({
    required this.balanceCents,
    required this.netWorthCents,
    required this.locale,
    required this.onTap,
    this.estimate = (incomingCents: 0, outgoingCents: 0),
    super.key,
  });

  /// Lifetime balance (D-07) shown as the primary value.
  final int balanceCents;

  /// Net worth (D-08) shown below the balance.
  final int netWorthCents;

  /// What recurring entries still bring and cost this month. Shown when
  /// there is any.
  final MonthEstimate estimate;

  /// Locale used by [shownAmount] for separators.
  final Locale locale;

  /// Opens the wallets the balance is made of.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = AgendaColors.of(context);
    final l10n = AppLocalizations.of(context);
    final ink = colors.onFill;

    String money(int cents) => shownAmount(context, cents, locale);
    Widget line(String label, int cents) => Wrap(
      spacing: 8,
      children: [
        Text(label, style: text.bodyMedium?.copyWith(color: ink)),
        Text(
          money(cents),
          style: agendaNumbers(text.bodyMedium!.copyWith(color: ink)),
        ),
      ],
    );
    final (:incomingCents, :outgoingCents) = estimate;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.currentBalance,
                style: text.bodyLarge?.copyWith(color: ink),
              ),
            ),
            Text(
              l10n.wallets,
              style: text.bodyMedium?.copyWith(color: ink),
            ),
            Icon(Icons.chevron_right, size: 20, color: ink),
          ],
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            shownAmount(context, balanceCents, locale),
            style: agendaNumbers(
              TextStyle(fontSize: 38, color: ink, height: 1.2),
            ).copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 12),
        line(l10n.netWorth, netWorthCents),
        if (incomingCents + outgoingCents > 0) ...[
          Divider(height: 24, color: ink.withValues(alpha: 0.25)),
          if (incomingCents > 0) line(l10n.estimateIncoming, incomingCents),
          if (outgoingCents > 0) line(l10n.estimateOutgoing, outgoingCents),
          const SizedBox(height: 4),
          Text(
            l10n.estimateMonthEnd,
            style: text.bodyMedium?.copyWith(color: ink),
          ),
          Text(
            money(netWorthCents + incomingCents - outgoingCents),
            style: agendaNumbers(text.titleLarge!.copyWith(color: ink)),
          ),
        ],
      ],
    );
    return Material(
      color: colors.fill,
      borderRadius: BorderRadius.circular(AgendaRadii.hero),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(22), child: content),
      ),
    );
  }
}
