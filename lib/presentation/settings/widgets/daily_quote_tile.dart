import 'dart:async';

import 'package:agenda/application/shared/daily_quote/daily_quote_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/card_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Settings > General > Frase do dia (UX-10).
class DailyQuoteTile extends StatelessWidget {
  const DailyQuoteTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.watch<DailyQuoteCubit>();
    return SwitchListTile(
      secondary: const RowIcon(Icons.format_quote),
      title: Text(l10n.dailyQuoteLabel),
      subtitle: Text(l10n.dailyQuoteDesc),
      value: cubit.state,
      onChanged: (value) => unawaited(cubit.setEnabled(enabled: value)),
    );
  }
}
