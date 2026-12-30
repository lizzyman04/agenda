import 'dart:async';

import 'package:agenda/application/shared/currency/currency_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shared/widgets/amount_visibility.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// How amounts show the currency: MT or MZN, on the left or on the right.
/// The options are examples of the result.
class CurrencyStyle extends StatelessWidget {
  const CurrencyStyle({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.watch<CurrencyCubit>();
    final shown = cubit.state;
    final locale = Localizations.localeOf(context);
    String example({required bool after}) =>
        exampleAmount(locale, shown.symbol, after: after);
    final heading = Theme.of(context).textTheme.labelLarge;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        if (shown.currency.symbol != shown.code) ...[
          Text(l10n.currencyWritten, style: heading),
          ViewSwitcher<bool>(
            options: {false: shown.currency.symbol, true: shown.code},
            selected: shown.asCode,
            onSelected: (asCode) => unawaited(cubit.showCode(asCode: asCode)),
          ),
        ],
        Text(l10n.currencyPosition, style: heading),
        ViewSwitcher<bool>(
          options: {
            false: example(after: false),
            true: example(after: true),
          },
          selected: shown.after,
          onSelected: (after) => unawaited(cubit.placeAfter(after: after)),
        ),
      ],
    );
  }
}
