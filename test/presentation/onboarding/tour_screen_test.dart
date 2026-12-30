import 'package:agenda/application/notifications/reminder_access_cubit.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/onboarding/screens/tour_screen.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _Access extends MockCubit<ReminderAccess>
    implements ReminderAccessCubit {}

void main() {
  final l10n = lookupAppLocalizations(const Locale('pt', 'BR'));
  late _Access access;
  late int done;

  setUp(() {
    done = 0;
    access = _Access();
    when(access.refresh).thenAnswer((_) async {});
    when(access.allow).thenAnswer((_) async {});
    when(() => access.state).thenReturn(ReminderAccess.notificationsOff);
  });

  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    BlocProvider<ReminderAccessCubit>.value(
      value: access,
      child: MaterialApp(
        locale: const Locale('pt', 'BR'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: TourScreen(onDone: () async => done++),
      ),
    ),
  );

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  testWidgets('four pages, then the permission, then the app', (tester) async {
    await pump(tester);
    for (final title in [
      l10n.tourTodayTitle,
      l10n.tourTasksTitle,
      l10n.tourFinanceTitle,
    ]) {
      expect(find.text(title), findsOneWidget);
      await tap(tester, l10n.tourNext);
    }
    expect(find.text(l10n.tourRemindersTitle), findsOneWidget);
    verifyNever(access.allow);

    await tap(tester, l10n.tourAllow);
    verify(access.allow).called(1);
    expect(done, 1);
  });

  testWidgets('back returns to the page before', (tester) async {
    await pump(tester);
    await tap(tester, l10n.tourNext);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(l10n.tourTodayTitle), findsOneWidget);
    expect(done, 0);
  });

  testWidgets('skipping asks for nothing', (tester) async {
    await pump(tester);
    await tap(tester, l10n.tourSkip);
    verifyNever(access.allow);
    expect(done, 1);
  });
}
