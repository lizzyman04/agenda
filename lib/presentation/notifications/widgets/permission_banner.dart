import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// A non-blocking card that explains a missing permission and offers one
/// action to fix it.
class PermissionBanner extends StatelessWidget {
  const PermissionBanner({
    required this.title,
    required this.body,
    required this.actionLabel,
    required this.onAction,
    this.onLater,
    super.key,
  });

  final String title;
  final String body;
  final String actionLabel;
  final VoidCallback onAction;

  /// Puts the card away; without it there is no such button.
  final VoidCallback? onLater;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = AgendaColors.of(context);
    final ink = colors.onBlock;
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.sun,
        borderRadius: BorderRadius.circular(AgendaRadii.block),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 12,
            children: [
              Icon(Icons.notifications_off_outlined, color: ink),
              Expanded(
                child: Text(
                  title,
                  style: text.titleMedium?.copyWith(color: ink),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(body, style: text.bodyMedium?.copyWith(color: ink)),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: [
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: ink,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(64, 48),
                ),
                onPressed: onAction,
                child: Text(actionLabel, textAlign: TextAlign.center),
              ),
              if (onLater != null)
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: ink,
                    minimumSize: const Size(64, 48),
                  ),
                  onPressed: onLater,
                  child: Text(AppLocalizations.of(context).autoStartLater),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
