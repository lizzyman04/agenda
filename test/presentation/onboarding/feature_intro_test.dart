import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/application/lock/app_lock_state.dart';
import 'package:agenda/application/onboarding/feature_intro_cubit.dart';
import 'package:agenda/application/shared/daily_quote/daily_quote_cubit.dart';
import 'package:agenda/domain/onboarding/app_feature.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/onboarding/intro/feature_intro_gate.dart';
import 'package:agenda/presentation/onboarding/intro/feature_intro_sheet.dart';
import 'package:agenda/presentation/shell/shell_navigation.dart';
import 'package:agenda/presentation/tasks/tasks_view.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support/app_fonts.dart';
import '../../support/feature_intro_fake.dart';

class _Lock extends MockCubit<AppLockState> implements AppLockCubit {}

class _Quotes extends MockCubit<bool> implements DailyQuoteCubit {}

void main() {
  final l10n = lookupAppLocalizations(const Locale('pt', 'BR'));
  final sheet = find.byType(FeatureIntroSheet);
  late MockFeatureIntroCubit intros;
  late _Lock lock;
  late _Quotes quotes;

  setUpAll(loadAppFonts);

  setUp(() {
    appTab.value = AppTab.today;
    tasksView.value = TasksView.list;
    intros = quietFeatureIntro();
    var due = true;
    when(() => intros.isDue(any())).thenAnswer((_) => due);
    when(
      () => intros.next(any()),
    ).thenAnswer((_) async => AppFeature.calendar);
    when(() => intros.markIntroduced(any(), any())).thenAnswer((_) async {
      due = false;
    });
    when(
      () => intros.setEnabled(enabled: any(named: 'enabled')),
    ).thenAnswer((_) async {});
    lock = _Lock();
    when(
      () => lock.state,
    ).thenReturn(const AppLockState(pinEnabled: false, locked: false));
    quotes = _Quotes();
    when(() => quotes.isDue(any())).thenReturn(false);
  });

  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<FeatureIntroCubit>.value(value: intros),
          BlocProvider<AppLockCubit>.value(value: lock),
          BlocProvider<DailyQuoteCubit>.value(value: quotes),
        ],
        child: const MaterialApp(
          locale: Locale('pt', 'BR'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: FeatureIntroGate(child: Scaffold(body: Text('Hoje'))),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  }

  testWidgets('introduces the feature once and takes the user there', (
    tester,
  ) async {
    await pump(tester);
    expect(sheet, findsOneWidget);
    expect(find.text(l10n.introCalendarTitle), findsOneWidget);
    verify(() => intros.markIntroduced(AppFeature.calendar, any())).called(1);

    await tester.tap(find.text(l10n.introTry));
    await tester.pumpAndSettle();
    expect(appTab.value, AppTab.tasks);
    expect(tasksView.value, TasksView.calendar);

    await tester.pump(const Duration(seconds: 2));
    expect(sheet, findsNothing, reason: 'changing tabs asks again');
  });

  testWidgets('"Não mostrar mais" switches the introductions off', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text(l10n.introNever));
    await tester.pumpAndSettle();
    verify(() => intros.setEnabled(enabled: false)).called(1);
    expect(appTab.value, AppTab.today);
  });

  testWidgets('waits for the PIN and for the quote of the day', (tester) async {
    when(
      () => lock.state,
    ).thenReturn(const AppLockState(pinEnabled: true, locked: true));
    await pump(tester);
    expect(sheet, findsNothing);

    when(
      () => lock.state,
    ).thenReturn(const AppLockState(pinEnabled: true, locked: false));
    when(() => quotes.isDue(any())).thenReturn(true);
    appTab.value = AppTab.finance;
    await tester.pump(const Duration(seconds: 2));
    expect(sheet, findsNothing);

    when(() => quotes.isDue(any())).thenReturn(false);
    appTab.value = AppTab.today;
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(sheet, findsOneWidget);
  });

  testWidgets('shows nothing when every feature was used', (tester) async {
    when(() => intros.next(any())).thenAnswer((_) async => null);
    await pump(tester);
    expect(sheet, findsNothing);
    verifyNever(() => intros.markIntroduced(any(), any()));
  });
}
