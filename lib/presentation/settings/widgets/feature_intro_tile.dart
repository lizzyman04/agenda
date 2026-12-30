import 'dart:async';

import 'package:agenda/application/onboarding/feature_intro_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/card_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Settings > General > Conhecer as funções (UX-13).
class FeatureIntroTile extends StatelessWidget {
  const FeatureIntroTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.watch<FeatureIntroCubit>();
    return SwitchListTile(
      secondary: const RowIcon(Icons.lightbulb_outline),
      title: Text(l10n.introTile),
      subtitle: Text(l10n.introTileDesc),
      value: cubit.state,
      onChanged: (value) => unawaited(cubit.setEnabled(enabled: value)),
    );
  }
}
