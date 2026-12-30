import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/application/onboarding/feature_intro_cubit.dart';
import 'package:agenda/application/settings/security_settings_cubit.dart';
import 'package:agenda/application/shared/appearance/appearance_cubit.dart';
import 'package:agenda/application/shared/currency/currency_cubit.dart';
import 'package:agenda/application/shared/daily_quote/daily_quote_cubit.dart';
import 'package:agenda/application/shared/locale/locale_cubit.dart';
import 'package:agenda/application/shared/locale/locale_state.dart';
import 'package:agenda/application/tasks/task_list/task_list_cubit.dart';
import 'package:agenda/application/tasks/task_list/task_list_state.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/core/config/app_config.dart';
import 'package:agenda/domain/lock/device_auth_gateway.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/infrastructure/lock/excursion_guard_impl.dart';
import 'package:agenda/presentation/backup/screens/backup_screen.dart';
import 'package:agenda/presentation/notifications/screens/notification_settings_screen.dart';
import 'package:agenda/presentation/onboarding/screens/privacy_statement_screen.dart';
import 'package:agenda/presentation/settings/screens/currency_screen.dart';
import 'package:agenda/presentation/settings/screens/settings_screen.dart';
import 'package:agenda/presentation/tasks/widgets/task_list_view.dart';
import 'package:agenda/presentation/today/widgets/today_header.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/feature_intro_fake.dart';
import '../../support/lock_fakes.dart';

class MockTaskListCubit extends MockCubit<TaskListState>
    implements TaskListCubit {}

/// Records every route pushed so a test can inspect where a row leads.
class _RecordingObserver extends NavigatorObserver {
  final pushed = <Route<dynamic>>[];

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    pushed.add(route);
  }
}

late AppearanceCubit appearanceCubit;
late DailyQuoteCubit quoteCubit;
late CurrencyCubit currencyCubit;

/// The cubits sit above MaterialApp, so a change rebuilds the app.
Widget _app(
  LocaleCubit localeCubit,
  Widget home, {
  List<NavigatorObserver> observers = const [],
  double textScale = 1,
}) {
  return MultiBlocProvider(
    providers: [
      BlocProvider<LocaleCubit>.value(value: localeCubit),
      BlocProvider<AppearanceCubit>.value(value: appearanceCubit),
      BlocProvider<DailyQuoteCubit>.value(value: quoteCubit),
      BlocProvider<CurrencyCubit>.value(value: currencyCubit),
      BlocProvider<FeatureIntroCubit>(create: (_) => quietFeatureIntro()),
    ],
    child: BlocBuilder<LocaleCubit, LocaleState>(
      builder:
          (context, state) => MaterialApp(
            locale: state.locale,
            theme: AgendaTheme.light,
            darkTheme: AgendaTheme.dark,
            themeMode: context.watch<AppearanceCubit>().state,
            navigatorObservers: observers,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            builder:
                (context, child) => MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: TextScaler.linear(textScale)),
                  child: child!,
                ),
            home: home,
          ),
    ),
  );
}

void main() {
  late LocaleCubit localeCubit;
  late AppLockCubit appLock;
  late MockDeviceAuthGateway gateway;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    localeCubit = LocaleCubit(prefs);
    appearanceCubit = AppearanceCubit(prefs);
    quoteCubit = DailyQuoteCubit(prefs);
    currencyCubit = CurrencyCubit(prefs);
    appLock = AppLockCubit(prefs, ExcursionGuardImpl());
    gateway = MockDeviceAuthGateway();
    when(
      gateway.biometricAvailability,
    ).thenAnswer((_) async => BiometricAvailability.enrolled);
    getIt.registerFactory<SecuritySettingsCubit>(
      () => SecuritySettingsCubit(prefs, appLock, gateway),
    );
  });

  tearDown(() async {
    await localeCubit.close();
    await appearanceCubit.close();
    await appLock.close();
    await getIt.reset();
  });

  group('Settings entry point (D-09)', () {
    testWidgets('the gear on Hoje opens Settings', (tester) async {
      final taskCubit = MockTaskListCubit();
      when(taskCubit.start).thenAnswer((_) async {});
      whenListen(
        taskCubit,
        const Stream<TaskListState>.empty(),
        initialState: const TaskListLoaded(items: []),
      );

      await tester.pumpWidget(
        _app(
          localeCubit,
          BlocProvider<TaskListCubit>.value(
            value: taskCubit,
            child: Scaffold(
              body: TodayHeader(day: DateTime(2026, 3, 10), plan: null),
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.settings_outlined), findsOneWidget);
      expect(find.byTooltip('Configurações'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.settings_outlined));
      await tester.pumpAndSettle();

      expect(find.byType(SettingsScreen), findsOneWidget);
    });
  });

  group('Appearance (UX-07)', () {
    testWidgets('choosing Escuro applies at once and is stored', (
      tester,
    ) async {
      await tester.pumpWidget(_app(localeCubit, const SettingsScreen()));
      expect(find.text('Igual ao aparelho'), findsOneWidget);

      await tester.tap(find.text('Aparência'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Escuro'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Escuro'), findsOneWidget);
      final context = tester.element(find.byType(SettingsScreen));
      expect(Theme.of(context).brightness, Brightness.dark);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('appearance'), 'dark');
    });

    testWidgets('the currency is found by search and applied', (tester) async {
      await tester.pumpWidget(_app(localeCubit, const SettingsScreen()));
      expect(find.text('Metical moçambicano (MT)'), findsOneWidget);
      await tester.tap(find.text('Moeda'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'xyz');
      await tester.pumpAndSettle();
      expect(find.text('Nenhuma moeda encontrada'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'dolar can');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dólar canadense'));
      await tester.pumpAndSettle();
      expect(find.text(r'Dólar canadense (C$)'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('currency'), 'CAD');
    });

    testWidgets('the currency list fits 320 px at 200% text', (tester) async {
      tester.view
        ..physicalSize = const Size(320, 568)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(localeCubit, const CurrencyScreen(), textScale: 2),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('the quote of the day can be switched off', (tester) async {
      await tester.pumpWidget(_app(localeCubit, const SettingsScreen()));
      await tester.tap(find.text('Frase do dia'));
      await tester.pumpAndSettle();
      expect(quoteCubit.state, isFalse);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool('daily_quote_enabled'), isFalse);
    });

    testWidgets('the dialog fits 320 px at 200% text', (tester) async {
      tester.view
        ..physicalSize = const Size(320, 568)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(localeCubit, const SettingsScreen(), textScale: 2),
      );
      await tester.scrollUntilVisible(find.text('Aparência'), 100);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Aparência'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('Language (D-11, UX-01)', () {
    testWidgets('choosing English re-renders the app at once', (tester) async {
      await tester.pumpWidget(_app(localeCubit, const SettingsScreen()));

      expect(find.text('Configurações'), findsOneWidget);
      expect(find.text('Português'), findsOneWidget);

      await tester.tap(find.text('Idioma'));
      await tester.pumpAndSettle();

      expect(find.byType(RadioListTile<Locale>), findsNWidgets(2));
      expect(find.text('Escolher idioma'), findsOneWidget);

      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('Language'), findsOneWidget);
      expect(localeCubit.state.locale, const Locale('en'));
    });

    testWidgets('Cancel closes the dialog without changing the language', (
      tester,
    ) async {
      await tester.pumpWidget(_app(localeCubit, const SettingsScreen()));

      await tester.tap(find.text('Idioma'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Configurações'), findsOneWidget);
      expect(localeCubit.state.locale, const Locale('pt', 'BR'));
    });
  });

  group('Sections (D-10)', () {
    testWidgets('headers run General, Security, Notifications, Data, About', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_app(localeCubit, const SettingsScreen()));

      double top(String title) =>
          tester
              .getTopLeft(find.widgetWithText(TaskGroupTitle, title))
              .dy;

      expect(top('Geral'), lessThan(top('Segurança')));
      expect(top('Segurança'), lessThan(top('Notificações')));
      expect(top('Notificações'), lessThan(top('Dados')));
      expect(top('Dados'), lessThan(top('Sobre')));
      expect(find.byType(Divider), findsNothing);
    });

    testWidgets('a resumed lifecycle event refreshes biometric availability', (
      tester,
    ) async {
      await tester.pumpWidget(_app(localeCubit, const SettingsScreen()));
      await tester.pumpAndSettle();
      verify(gateway.biometricAvailability).called(1);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();

      verify(gateway.biometricAvailability).called(1);
    });

    testWidgets('at 200% text the language dialog scrolls to every option', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(localeCubit, const SettingsScreen(), textScale: 2),
      );

      await tester.tap(find.text('Idioma'));
      await tester.pumpAndSettle();
      final english = find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('English'),
      );
      await tester.scrollUntilVisible(
        english,
        50,
        scrollable:
            find
                .descendant(
                  of: find.byType(AlertDialog),
                  matching: find.byType(Scrollable),
                )
                .first,
      );
      await tester.tap(english);
      await tester.pumpAndSettle();

      expect(localeCubit.state.locale, const Locale('en'));
      expect(tester.takeException(), isNull);
    });

    testWidgets('the version row shows AppConfig.version and has no action', (
      tester,
    ) async {
      await tester.pumpWidget(_app(localeCubit, const SettingsScreen()));
      await tester.scrollUntilVisible(find.text(AppConfig.version), 100);

      final tile = tester.widget<ListTile>(
        find.ancestor(
          of: find.text(AppConfig.version),
          matching: find.byType(ListTile),
        ),
      );
      expect(tile.onTap, isNull);
      expect(tile.trailing, isNull);
    });

    // Tapping records the push; the route is never built (no pump), so the
    // feature pages need no DI. The test calls the builder instead.
    Future<Widget> pageFor(WidgetTester tester, String rowTitle) async {
      final observer = _RecordingObserver();
      await tester.pumpWidget(
        _app(localeCubit, const SettingsScreen(), observers: [observer]),
      );
      await tester.scrollUntilVisible(find.text(rowTitle), 100);
      final before = observer.pushed.length;
      await tester.ensureVisible(find.text(rowTitle));
      await tester.pumpAndSettle();
      await tester.tap(find.text(rowTitle));

      expect(observer.pushed.length, before + 1);
      final route = observer.pushed.last as MaterialPageRoute<void>;
      return route.builder(tester.element(find.byType(SettingsScreen)));
    }

    testWidgets('Notifications row pushes NotificationSettingsScreen', (
      tester,
    ) async {
      final page = await pageFor(
        tester,
        'Tipos, horários e horário de silêncio',
      );
      expect(page, isA<NotificationSettingsScreen>());
    });

    testWidgets('Data row pushes BackupScreen', (tester) async {
      final page = await pageFor(tester, 'Backup e restauração');
      expect(page, isA<BackupScreen>());
    });

    testWidgets('Privacy row pushes the read-only statement (D-14)', (
      tester,
    ) async {
      final page = await pageFor(tester, 'Privacidade');
      expect(page, isA<PrivacyStatementScreen>());
      expect((page as PrivacyStatementScreen).readOnly, isTrue);
    });

    testWidgets('scrolls at 200% text on 320x568 with no overflow', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(localeCubit, const SettingsScreen(), textScale: 2),
      );

      await tester.scrollUntilVisible(find.text(AppConfig.version), 100);
      await tester.pumpAndSettle();

      expect(find.text(AppConfig.version), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
