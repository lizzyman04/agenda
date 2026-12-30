import 'package:agenda/application/shared/currency/currency_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/settings/screens/currency_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('MZN on the right is two taps, shown as it will look', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final cubit = CurrencyCubit(await SharedPreferences.getInstance());
    addTearDown(cubit.close);
    await tester.pumpWidget(
      BlocProvider<CurrencyCubit>.value(
        value: cubit,
        child: const MaterialApp(
          locale: Locale('pt', 'BR'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: CurrencyScreen(),
        ),
      ),
    );
    expect(find.text('MT 1.350,00'), findsOneWidget);

    await tester.tap(find.text('MZN'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1.350,00 MZN'));
    await tester.pumpAndSettle();

    expect((cubit.state.symbol, cubit.state.after), ('MZN', true));
  });
}
