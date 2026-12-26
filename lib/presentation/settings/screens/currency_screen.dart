import 'dart:async';

import 'package:agenda/application/shared/currency/currency_cubit.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/core/constants/currencies.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Picks the currency of the app from a searchable list. A tap applies it and
/// goes back.
class CurrencyScreen extends StatefulWidget {
  const CurrencyScreen({super.key});

  @override
  State<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<CurrencyScreen> {
  String _query = '';

  void _choose(Currency currency) {
    unawaited(context.read<CurrencyCubit>().choose(currency));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final current = context.watch<CurrencyCubit>().state.code;
    final found = Currencies.all.where((c) => c.matches(_query)).toList();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.currencyLabel)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: l10n.currencySearchHint,
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surfaceContainerLow,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AgendaRadii.field),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          Expanded(
            child:
                found.isEmpty
                    ? Center(child: Text(l10n.currencyNotFound))
                    : ListView.builder(
                      itemCount: found.length,
                      itemBuilder: (_, i) {
                        final currency = found[i];
                        final selected = currency.code == current;
                        return ListTile(
                          title: Text(currency.nameIn(code)),
                          subtitle: Text(
                            '${currency.code} · ${currency.symbol}',
                          ),
                          selected: selected,
                          trailing: selected ? const Icon(Icons.check) : null,
                          onTap: () => _choose(currency),
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }
}
