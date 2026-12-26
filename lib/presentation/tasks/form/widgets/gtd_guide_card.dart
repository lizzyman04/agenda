import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Opens the GTD guide.
class GtdGuideCard extends StatelessWidget {
  const GtdGuideCard({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AgendaColors.of(context);
    final text = Theme.of(context).textTheme;
    return Material(
      color: colors.sun,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        textColor: colors.onBlock,
        iconColor: colors.onBlock,
        title: Text(
          l10n.gtdGuide,
          style: text.titleMedium?.copyWith(color: colors.onBlock),
        ),
        subtitle: Text(l10n.gtdGuideDesc),
        trailing: const Icon(Icons.arrow_forward),
      ),
    );
  }
}
