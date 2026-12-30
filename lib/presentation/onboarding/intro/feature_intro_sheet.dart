import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/onboarding/app_feature.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/onboarding/intro/feature_intro_text.dart';
import 'package:flutter/material.dart';

/// What the user answered to an introduction.
enum IntroAnswer { open, later, never }

/// Introduces [feature]: what it is for, and a way to try it at once.
Future<IntroAnswer?> showFeatureIntro(
  BuildContext context,
  AppFeature feature,
) => showModalBottomSheet<IntroAnswer>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => FeatureIntroSheet(feature),
);

class FeatureIntroSheet extends StatelessWidget {
  const FeatureIntroSheet(this.feature, {super.key});

  final AppFeature feature;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = AgendaColors.of(context);
    final intro = featureIntroText(l10n, feature);
    void answer(IntroAnswer answer) => Navigator.of(context).pop(answer);
    const wide = Size.fromHeight(52);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: colors.sun,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(intro.icon, size: 36, color: colors.onBlock),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.introEyebrow,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Semantics(
            header: true,
            child: Text(intro.title, style: theme.textTheme.headlineSmall),
          ),
          const SizedBox(height: 8),
          Text(intro.body, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 22),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: wide),
            onPressed: () => answer(IntroAnswer.open),
            child: Text(l10n.introTry),
          ),
          TextButton(
            style: TextButton.styleFrom(minimumSize: wide),
            onPressed: () => answer(IntroAnswer.later),
            child: Text(l10n.autoStartLater),
          ),
          TextButton(
            style: TextButton.styleFrom(minimumSize: wide),
            onPressed: () => answer(IntroAnswer.never),
            child: Text(l10n.introNever),
          ),
        ],
      ),
    );
  }
}
