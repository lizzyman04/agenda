import 'dart:async';

import 'package:agenda/application/shared/currency/currency_cubit.dart';
import 'package:agenda/core/constants/currencies.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/settings/widgets/currency_style.dart';
import 'package:agenda/presentation/shared/widgets/search_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Picks how amounts show the currency, and the currency from a searchable
/// list. A tap on one applies it and goes back.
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
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
            sliver: SliverList.list(
              children: [
                const CurrencyStyle(),
                const SizedBox(height: 16),
                SearchField(
                  hint: l10n.currencySearchHint,
                  onChanged: (value) => setState(() => _query = value),
                ),
              ],
            ),
          ),
          if (found.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Center(child: Text(l10n.currencyNotFound)),
              ),
            ),
          SliverList.builder(
            itemCount: found.length,
            itemBuilder: (_, i) {
              final currency = found[i];
              final selected = currency.code == current;
              return ListTile(
                title: Text(currency.nameIn(code)),
                subtitle: Text('${currency.code} · ${currency.symbol}'),
                selected: selected,
                trailing: selected ? const Icon(Icons.check) : null,
                onTap: () => _choose(currency),
              );
            },
          ),
        ],
      ),
    );
  }
}
