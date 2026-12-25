// One lock layer per lock episode (DATA-05, D-02, D-03, D-06): a return past
// the timeout drops whatever was open on the lock layer, the credential
// prompt's own trip does not, and a relock during the unlock fade comes back
// with a working keypad.

import 'dart:async';

import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/application/lock/lock_screen_cubit.dart';
import 'package:agenda/application/lock/pin_verifier.dart';
import 'package:agenda/application/lock/setup/pin_setup_cubit.dart';
import 'package:agenda/config/di/injection.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/lock/device_auth_gateway.dart';
import 'package:agenda/domain/lock/lock_attempts.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/infrastructure/lock/excursion_guard_impl.dart';
import 'package:agenda/presentation/lock/screens/lock_screen.dart';
import 'package:agenda/presentation/lock/screens/pin_setup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/fake_clock.dart';
import '../../support/lock_fakes.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('pt', 'BR'));
  final resetScreen = find.byType(PinSetupScreen, skipOffstage: false);
  late FakeClock clock;
  late ExcursionGuardImpl guard;
  late MockLockDeviceAuth deviceAuth;
  late AppLockCubit appLock;
  late Completer<DeviceAuthResult> prompt;

  setUpAll(registerLockFallbacks);

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'pin_configured': true,
      'lock_timeout_seconds': 60,
    });
    clock = FakeClock();
    guard = ExcursionGuardImpl(clock: clock.call);
    appLock = AppLockCubit(
      await SharedPreferences.getInstance(),
      guard,
      clock: clock.call,
    );
    final verifier = MockPinVerifier();
    when(
      verifier.loadAttempts,
    ).thenAnswer((_) async => const Success(LockAttempts.none));
    when(
      () => verifier.verify('1234', any()),
    ).thenAnswer((_) async => const PinVerified());
    // Like the real gateway, the prompt runs inside the excursion guard.
    deviceAuth = pinOnlyDeviceAuth();
    when(
      () => deviceAuth.confirmForgotPin(any()),
    ).thenAnswer((_) => guard.run(() => prompt.future));
    getIt
      ..registerFactory<LockScreenCubit>(
        () => LockScreenCubit(verifier, appLock, deviceAuth, clock: clock.call),
      )
      ..registerFactory<PinSetupCubit>(
        () => PinSetupCubit(MockPinLifecycle(), verifier, clock: clock.call),
      );
  });

  tearDown(() async {
    await appLock.close();
    await getIt.reset();
  });

  Future<void> pumpLock(WidgetTester tester) async {
    // Created here: a completer from setUp lives outside the fake zone.
    prompt = Completer<DeviceAuthResult>();
    tester.view
      ..physicalSize = const Size(1200, 2700)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpWidget(lockTestApp(appLock: appLock));
    await tester.pumpAndSettle();
    expect(find.byType(LockScreen), findsOneWidget);
  }

  Future<void> tapForgot(WidgetTester tester) async {
    final forgot = find.widgetWithText(TextButton, l10n.lockForgotPin);
    await tester.ensureVisible(forgot);
    await tester.tap(forgot);
    await tester.pumpAndSettle();
  }

  Future<void> tapPin(WidgetTester tester) async {
    for (final d in ['1', '2', '3', '4']) {
      await tester.tap(find.text(d).last);
      await tester.pump();
    }
  }

  void leave(WidgetTester tester) =>
      tester.binding
        ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
        ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
        ..handleAppLifecycleStateChanged(AppLifecycleState.paused);

  void comeBack(WidgetTester tester) =>
      tester.binding
        ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
        ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
        ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);

  Future<void> trip(WidgetTester tester, Duration away) async {
    leave(tester);
    clock.advance(away);
    comeBack(tester);
    await tester.pumpAndSettle();
  }

  Future<void> openReset(WidgetTester tester) async {
    await pumpLock(tester);
    prompt.complete(DeviceAuthResult.success);
    await tapForgot(tester);
    expect(resetScreen, findsOneWidget);
    // Past the guard's grace: the next trip is not part of the prompt.
    clock.advance(const Duration(seconds: 10));
  }

  testWidgets('past the timeout: the reset screen is gone', (tester) async {
    await openReset(tester);

    await trip(tester, const Duration(minutes: 2));

    expect(resetScreen, findsNothing);
    expect(find.byType(LockScreen), findsOneWidget);
    expect(appLock.state.locked, isTrue);
  });

  testWidgets('one second short of the timeout: the reset screen stays', (
    tester,
  ) async {
    await openReset(tester);

    await trip(tester, const Duration(seconds: 59));

    expect(resetScreen, findsOneWidget);
    expect(appLock.state.locked, isTrue);
  });

  testWidgets('the prompt is the trip (4 min): success opens the reset '
      'screen', (tester) async {
    await pumpLock(tester);
    await tapForgot(tester);

    await trip(tester, const Duration(minutes: 4));
    prompt.complete(DeviceAuthResult.success);
    await tester.pumpAndSettle();

    expect(resetScreen, findsOneWidget);
  });

  testWidgets('the prompt is the trip (5 min): a late success opens '
      'nothing', (tester) async {
    await pumpLock(tester);
    await tapForgot(tester);

    await trip(tester, const Duration(minutes: 5));
    prompt.complete(DeviceAuthResult.success);
    await tester.pumpAndSettle();

    expect(resetScreen, findsNothing);
    expect(find.byType(LockScreen), findsOneWidget);
    expect(appLock.state.locked, isTrue);
  });

  testWidgets('relock during the unlock fade: the keypad still works', (
    tester,
  ) async {
    await pumpLock(tester);
    await tapPin(tester);
    expect(appLock.state.locked, isFalse);
    await tester.pump(const Duration(milliseconds: 40));
    expect(find.byType(LockScreen), findsOneWidget);

    await trip(tester, const Duration(minutes: 2));
    expect(appLock.state.locked, isTrue);

    await tapPin(tester);
    await tester.pumpAndSettle();
    expect(appLock.state.locked, isFalse);
    expect(find.byType(LockScreen), findsNothing);
  });
}
