import 'dart:async';

import 'package:agenda/config/di/injection.dart';
import 'package:agenda/domain/help/guide_opener.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/card_section.dart';
import 'package:flutter/material.dart';

/// Opens the guides of the site in the browser.
class GuidesTile extends StatelessWidget {
  const GuidesTile({super.key});

  Future<void> _open(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final opened = await getIt<GuideOpener>().open(
      portuguese: l10n.localeName.startsWith('pt'),
    );
    if (!opened) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.guidesFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListTile(
      leading: const RowIcon(Icons.menu_book_outlined),
      title: Text(l10n.guidesTitle),
      subtitle: Text(l10n.guidesDesc),
      trailing: const Icon(Icons.open_in_new),
      onTap: () => unawaited(_open(context)),
    );
  }
}
