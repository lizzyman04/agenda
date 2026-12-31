import 'package:agenda/application/finance/goal/goal_list_cubit.dart';
import 'package:agenda/application/finance/goal/goal_list_state.dart';
import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/application/lock/app_lock_state.dart';
import 'package:agenda/application/shared/daily_quote/daily_quote_cubit.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/shell/shell_navigation.dart';
import 'package:agenda/presentation/today/widgets/quote/daily_quote_dialog.dart';
import 'package:agenda/presentation/today/widgets/quote/daily_quote_gate.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/app_fonts.dart';

class _Goals extends MockCubit<GoalListState> implements GoalListCubit {}

class _Lock extends MockCubit<AppLockState> implements AppLockCubit {}

const _open = AppLockState(pinEnabled: true, locked: false);
const _locked = AppLockState(pinEnabled: true, locked: true);

void main() {
  setUpAll(loadAppFonts);

  late DailyQuoteCubit quotes;
  late _Lock lock;
  late _Goals goals;
  final dialog = find.byType(DailyQuoteDialog);

  setUp(() async {
    appTab.value = AppTab.today;
    SharedPreferences.setMockInitialValues({});
    quotes = DailyQuoteCubit(await SharedPreferences.getInstance());
    lock = _Lock();
    goals = _Goals();
    whenListen(
      goals,
      const Stream<GoalListState>.empty(),
      initialState: const GoalListLoaded(goals: []),
    );
    whenListen(lock, const Stream<AppLockState>.empty(), initialState: _open);
  });

  Future<void> pump(WidgetTester tester, {Key? key}) => tester.pumpWidget(
    MultiBlocProvider(
      key: key,
      providers: [
        BlocProvider<DailyQuoteCubit>.value(value: quotes),
        BlocProvider<AppLockCubit>.value(value: lock),
        BlocProvider<GoalListCubit>.value(value: goals),
      ],
      child: const MaterialApp(
        locale: Locale('pt', 'BR'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DailyQuoteGate(child: Scaffold(body: Text('Hoje'))),
      ),
    ),
  );

  Future<void> settle(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  }

  Future<void> comeBack(WidgetTester tester) async {
    [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ].forEach(tester.binding.handleAppLifecycleStateChanged);
    await settle(tester);
  }

  testWidgets('opens once, closes with a tap, and stays away', (tester) async {
    await pump(tester);
    expect(dialog, findsNothing);
    await settle(tester);
    expect(dialog, findsOneWidget);

    await tester.tap(find.text('Vamos lá'));
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);

    await comeBack(tester);
    expect(dialog, findsNothing);
    await pump(tester, key: UniqueKey());
    await settle(tester);
    expect(dialog, findsNothing);
  });

  testWidgets('a tap on the card or outside it closes it', (tester) async {
    await pump(tester);
    await settle(tester);
    await tester.tap(find.byType(Icon).first);
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
  });

  testWidgets('waits for the PIN', (tester) async {
    whenListen(
      lock,
      Stream.fromFuture(
        Future.delayed(const Duration(seconds: 5), () => _open),
      ),
      initialState: _locked,
    );
    await pump(tester);
    await tester.pump(const Duration(seconds: 3));
    expect(dialog, findsNothing);
    await tester.pump(const Duration(seconds: 2));
    await settle(tester);
    expect(dialog, findsOneWidget);
  });

  testWidgets('leaves another tab or screen alone, then shows on return', (
    tester,
  ) async {
    await pump(tester);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(
      MaterialPageRoute<void>(builder: (_) => const Scaffold()),
    ).ignore();
    await settle(tester);
    expect(dialog, findsNothing);

    navigator.pop();
    await tester.pumpAndSettle();
    appTab.value = AppTab.finance;
    await comeBack(tester);
    expect(dialog, findsNothing);

    appTab.value = AppTab.today;
    await comeBack(tester);
    expect(dialog, findsOneWidget);
  });

  testWidgets('switched off it never opens', (tester) async {
    await quotes.setEnabled(enabled: false);
    await pump(tester);
    await settle(tester);
    expect(dialog, findsNothing);
  });

  for (final hour in [9, 14, 20]) {
    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('fits 320 px and 200% text at $hour h, $locale', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            theme: hour == 14 ? AgendaTheme.dark : AgendaTheme.light,
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: MediaQuery.withClampedTextScaling(
              minScaleFactor: 2,
              child: DailyQuoteDialog(now: DateTime(2027, 1, 4, hour)),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      });
    }
  }

  testWidgets('a close goal takes the place of the usual quote', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('pt', 'BR'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DailyQuoteDialog(
          now: DateTime(2026, 12, 31, 9),
          goal: (title: 'Reserva', progress: 0.1, daysLeft: 10),
        ),
      ),
    );
    expect(find.text('Reserva · Faltam 10 dias'), findsOneWidget);
  });
}
