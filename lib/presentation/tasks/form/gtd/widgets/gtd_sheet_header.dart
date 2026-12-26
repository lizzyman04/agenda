import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Top of the GTD guide: back, how far along it is, and close.
///
/// [step] counts from zero and only along the main path, so the follow-up
/// questions do not move the bar backwards.
class GtdSheetHeader extends StatelessWidget {
  const GtdSheetHeader({
    required this.step,
    required this.totalSteps,
    required this.canGoBack,
    required this.onBack,
    required this.onClose,
    super.key,
  });

  final int step;
  final int totalSteps;
  final bool canGoBack;
  final VoidCallback onBack;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final material = MaterialLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 8, 8),
      child: Row(
        children: [
          if (canGoBack)
            IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: material.backButtonTooltip,
              onPressed: onBack,
            )
          else
            const SizedBox(width: 48),
          Expanded(
            child: Column(
              spacing: 6,
              children: [
                Text(
                  AppLocalizations.of(context).gtdStep(step + 1, totalSteps),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
                ExcludeSemantics(
                  child: LinearProgressIndicator(
                    value: (step + 1) / totalSteps,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                    backgroundColor: cs.surfaceContainerHighest,
                    color: cs.primary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            tooltip: material.closeButtonTooltip,
            onPressed: onClose,
          ),
        ],
      ),
    );
  }
}
