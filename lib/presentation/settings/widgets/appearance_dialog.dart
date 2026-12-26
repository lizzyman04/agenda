import 'dart:async';

import 'package:agenda/application/shared/appearance/appearance_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/card_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

String _modeName(AppLocalizations l10n, ThemeMode mode) => switch (mode) {
  ThemeMode.system => l10n.appearanceSystem,
  ThemeMode.light => l10n.appearanceLight,
  ThemeMode.dark => l10n.appearanceDark,
};

/// Settings > General > Aparência (UX-07).
///
/// The subtitle shows the current choice; tapping opens the dialog.
class AppearanceTile extends StatelessWidget {
  const AppearanceTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final mode = context.watch<AppearanceCubit>().state;
    return ListTile(
      leading: const RowIcon(Icons.dark_mode_outlined),
      title: Text(l10n.appearanceLabel),
      subtitle: Text(_modeName(l10n, mode)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => unawaited(showAppearanceDialog(context)),
    );
  }
}

/// Offers system, light and dark. Selecting one applies it at once and
/// closes the dialog.
Future<void> showAppearanceDialog(BuildContext context) {
  final cubit = context.read<AppearanceCubit>();
  return showDialog<void>(
    context: context,
    builder: (dialogContext) {
      final l10n = AppLocalizations.of(dialogContext);
      void select(ThemeMode? mode) {
        if (mode == null) return;
        unawaited(cubit.setMode(mode));
        Navigator.of(dialogContext).pop();
      }

      return AlertDialog(
        title: Text(l10n.appearanceLabel),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        content: SingleChildScrollView(
          child: RadioGroup<ThemeMode>(
            groupValue: cubit.state,
            onChanged: select,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final mode in ThemeMode.values)
                  RadioListTile<ThemeMode>(
                    value: mode,
                    title: Text(_modeName(l10n, mode)),
                  ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.cancelButton),
          ),
        ],
      );
    },
  );
}
