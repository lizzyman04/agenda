import 'package:agenda/config/theme/agenda_type.dart';
import 'package:flutter/material.dart';

/// A title, a line below it and an amount. With large text the amount moves
/// under the title.
class MoneyRow extends StatelessWidget {
  const MoneyRow({
    required this.title,
    required this.amount,
    this.subtitle,
    this.subtitleColor,
    this.amountColor,
    this.leading,
    this.trailing,
    this.onTap,
    this.stacked = false,
    super.key,
  });

  final String title;

  /// Already formatted for the screen.
  final String amount;
  final String? subtitle;
  final Color? subtitleColor;
  final Color? amountColor;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Always puts the amount under the title, for names of any length.
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final below = stacked || MediaQuery.textScalerOf(context).scale(10) > 14;
    final money = Text(
      amount,
      style: agendaNumbers(
        theme.textTheme.bodyLarge!.copyWith(color: amountColor),
      ).copyWith(fontWeight: FontWeight.w600),
    );
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 64),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            leading == null ? 18 : 6,
            10,
            trailing == null ? 18 : 8,
            10,
          ),
          child: Row(
            children: [
              if (leading case final leading?) ...[
                leading,
                const SizedBox(width: 6),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.bodyLarge),
                    if (subtitle case final subtitle?)
                      Text(
                        subtitle,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color:
                              subtitleColor ??
                              theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    if (below) money,
                  ],
                ),
              ),
              if (!below) ...[const SizedBox(width: 12), money],
              if (trailing case final trailing?) trailing,
            ],
          ),
        ),
      ),
    );
  }
}
