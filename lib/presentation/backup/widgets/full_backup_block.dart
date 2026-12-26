import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:flutter/material.dart';

/// The full backup, the first thing on the page.
///
/// A null [onExport] disables the button.
class FullBackupBlock extends StatelessWidget {
  const FullBackupBlock({required this.onExport, super.key});

  final VoidCallback? onExport;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final colors = AgendaColors.of(context);
    final ink = colors.onBlock;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.mint,
        borderRadius: BorderRadius.circular(AgendaRadii.block),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.backupExportJsonDesc,
            style: text.headlineSmall?.copyWith(color: ink),
          ),
          const SizedBox(height: 18),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: ink,
              foregroundColor: Colors.white,
            ),
            onPressed: onExport,
            child: Text(l10n.backupExportJson, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
