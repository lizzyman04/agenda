import 'dart:async';

import 'package:agenda/application/notifications/auto_start_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/card_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A row that opens the maker's auto-start page; nothing on other devices.
class AutoStartSection extends StatelessWidget {
  const AutoStartSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<AutoStartCubit>();
    if (!cubit.state) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return CardSection(
      title: l10n.autoStartHeader,
      children: [
        ListTile(
          leading: const RowIcon(Icons.phonelink_ring_outlined),
          title: Text(l10n.autoStartTitle),
          subtitle: Text(l10n.autoStartRow),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => unawaited(cubit.openSettings()),
        ),
      ],
    );
  }
}
