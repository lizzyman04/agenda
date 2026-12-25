// App SnackBars and the lock layer (DATA-05, T-05-56): nothing the app shows
// in a SnackBar, its Undo included, is visible or tappable while locked, with
// and without a screen reader.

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
import 'package:agenda/presentation/lock/widgets/lock_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/fake_clock.dart';
import '../../support/lock_fakes.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('pt', 'BR'));
  final undo = find.text('UNDO', skipOffstage: false);
  late FakeClock clock;
  late AppLockCubit appLock;
  late int undone;

  setUpAll(registerLockFallbacks);

  setUp(() async {
    undone = 0;
    SharedPreferences.setMockInitialValues({
      'pin_configured': true,
      'lock_timeout_seconds': 60,
    });
    clock = FakeClock();
    appLock = AppLockCubit(
      await SharedPreferences.getInstance(),
      ExcursionGuardImpl(clock: clock.call),
      clock: clock.call,
    );
    final verifier = MockPinVerifier();
    when(
      verifier.loadAttempts,
    ).thenAnswer((_) async => const Success(LockAttempts.none));
    when(
      () => verifier.verify('1234', any()),
    ).thenAnswer((_) async => const PinVerified());
    final deviceAuth = pinOnlyDeviceAuth();
    when(
      () => deviceAuth.confirmForgotPin(any()),
    ).thenAnswer((_) async => DeviceAuthResult.success);
    final lifecycle = MockPinLifecycle();
    when(() => lifecycle.reset(any())).thenAnswer((_) async => true);
    getIt
      ..registerFactory<LockScreenCubit>(
        () => LockScreenCubit(verifier, appLock, deviceAuth, clock: clock.call),
      )
      ..registerFactory<PinSetupCubit>(
        () => PinSetupCubit(lifecycle, verifier, clock: clock.call),
      );
  });

  tearDown(() async {
    await appLock.close();
    await getIt.reset();
  });

  ScaffoldMessengerState appMessenger(WidgetTester tester) =>
      ScaffoldMessenger.of(
        tester.element(find.byType(LockTestHome, skipOffstage: false)),
      );

  void showUndo(WidgetTester tester) => appMessenger(tester).showSnackBar(
    SnackBar(
      content: const Text('Deleted'),
      action: SnackBarAction(label: 'UNDO', onPressed: () => undone++),
    ),
  );

  Future<void> pumpApp(
    WidgetTester tester, {
    bool screenReader = false,
    bool unlocked = true,
  }) async {
    tester.view
      ..physicalSize = const Size(1200, 2700)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    if (screenReader) {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(accessibleNavigation: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
    }
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    if (unlocked) appLock.unlock();
    await tester.pumpWidget(lockTestApp(appLock: appLock));
    await tester.pumpAndSettle();
  }

  Future<void> trip(WidgetTester tester, Duration away) async {
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
      ..handleAppLifecycleStateChanged(AppLifecycleState.paused);
    clock.advance(away);
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> tapPin(WidgetTester tester, String pin) async {
    for (final d in pin.split('')) {
      await tester.tap(find.text(d).last);
      await tester.pump();
    }
    await tester.pump(const Duration(milliseconds: 200));
  }

  for (final screenReader in [false, true]) {
    testWidgets('locking drops the app SnackBar and its Undo '
        '(screen reader: $screenReader)', (tester) async {
      await pumpApp(tester, screenReader: screenReader);
      showUndo(tester);
      await tester.pump(const Duration(milliseconds: 400));
      expect(undo, findsOneWidget);

      await trip(tester, const Duration(minutes: 2));
      expect(find.byType(LockScreen), findsOneWidget);
      expect(undo, findsNothing);
      expect(tester.takeException(), isNull);

      await tapPin(tester, '1234');
      await tester.pumpAndSettle();
      expect(appLock.state.locked, isFalse);
      expect(undo, findsNothing);
      expect(undone, 0);
    });
  }

  testWidgets('a SnackBar posted while locked is not on the lock screen', (
    tester,
  ) async {
    await pumpApp(tester, unlocked: false);
    showUndo(tester);
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(LockScreen), findsOneWidget);
    expect(find.text('UNDO'), findsNothing);
  });

  testWidgets('a short trip keeps the SnackBar', (tester) async {
    await pumpApp(tester);
    showUndo(tester);
    await tester.pump(const Duration(milliseconds: 400));

    await trip(tester, const Duration(seconds: 2));

    expect(appLock.state.locked, isFalse);
    expect(find.text('UNDO'), findsOneWidget);
  });

  testWidgets('after a reset, the confirmation is on the app, not on the '
      'fading lock layer', (tester) async {
    await pumpApp(tester, unlocked: false);
    final forgot = find.widgetWithText(TextButton, l10n.lockForgotPin);
    await tester.ensureVisible(forgot);
    await tester.tap(forgot);
    await tester.pumpAndSettle();
    for (var i = 0; i < 2; i++) {
      for (final d in ['8', '6', '4', '2']) {
        await tester.tap(find.text(d).last);
        await tester.pump();
      }
      if (i == 0) await tester.pump(const Duration(milliseconds: 200));
    }
    await tester.pump(const Duration(milliseconds: 40));

    expect(appLock.state.locked, isFalse);
    final snack = find.text(l10n.pinChangedSnack);
    expect(snack, findsOneWidget);
    expect(find.byKey(lockFadeKey), findsOneWidget);
    expect(
      find.descendant(of: find.byKey(lockFadeKey), matching: snack),
      findsNothing,
    );
    await tester.pumpAndSettle();
  });
}
