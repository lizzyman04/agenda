import 'dart:async';

import 'package:agenda/application/shared/currency/currency_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/settings/screens/currency_screen.dart';
import 'package:agenda/presentation/shared/widgets/card_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Settings > General > Moeda.
class CurrencyTile extends StatelessWidget {
  const CurrencyTile({super.key});

  @override
  Widget build(BuildContext context) {
    final currency = context.watch<CurrencyCubit>().state;
    final code = Localizations.localeOf(context).languageCode;
    return ListTile(
      leading: const RowIcon(Icons.payments_outlined),
      title: Text(AppLocalizations.of(context).currencyLabel),
      subtitle: Text('${currency.currency.nameIn(code)} (${currency.symbol})'),
      trailing: const Icon(Icons.chevron_right),
      onTap:
          () => unawaited(
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const CurrencyScreen()),
            ),
          ),
    );
  }
}
