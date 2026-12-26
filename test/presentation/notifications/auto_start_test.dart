import 'package:agenda/application/lock/app_lock_cubit.dart';
import 'package:agenda/application/lock/app_lock_state.dart';
import 'package:agenda/application/notifications/auto_start_cubit.dart';
import 'package:agenda/core/constants/storage_keys.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/notifications/widgets/auto_start_gate.dart';
import 'package:agenda/presentation/notifications/widgets/auto_start_section.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/auto_start_fake.dart';

class _Lock extends MockCubit<AppLockState> implements AppLockCubit {}

void main() {
  late FakeAutoStartService service;
  late SharedPreferences prefs;
  late _Lock lock;
  final notice = find.text('Lembretes com o app fechado');

  Future<void> setStored(Map<String, Object> stored) async {
    SharedPreferences.setMockInitialValues(stored);
    prefs = await SharedPreferences.getInstance();
  }

  void setLocked({required bool locked}) => whenListen(
    lock,
    const Stream<AppLockState>.empty(),
    initialState: AppLockState(pinEnabled: true, locked: locked),
  );

  setUp(() async {
    service = FakeAutoStartService();
    lock = _Lock();
    setLocked(locked: false);
    await setStored({StorageKeys.notifPermissionAsked: true});
  });

  Future<void> pump(WidgetTester tester, Widget page) async {
    await tester.pumpWidget(
      MultiBlocProvider(
        key: UniqueKey(),
        providers: [
          BlocProvider<AutoStartCubit>(
            create: (_) => AutoStartCubit(service, prefs)..start().ignore(),
          ),
          BlocProvider<AppLockCubit>.value(value: lock),
        ],
        child: MaterialApp(
          locale: const Locale('pt', 'BR'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: page,
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  }

  const gate = AutoStartGate(child: Scaffold(body: Text('Hoje')));

  testWidgets('tells once and opens the page', (tester) async {
    await pump(tester, gate);
    expect(notice, findsOneWidget);
    await tester.tap(find.text('Permitir'));
    await tester.pumpAndSettle();
    expect(service.opened, 1);

    await pump(tester, gate);
    expect(notice, findsNothing);
  });

  testWidgets('"not now" opens nothing and is remembered', (tester) async {
    await pump(tester, gate);
    await tester.tap(find.text('Agora não'));
    await tester.pumpAndSettle();
    expect(service.opened, 0);
    await pump(tester, gate);
    expect(notice, findsNothing);
  });

  testWidgets('says nothing before the first reminder', (tester) async {
    await setStored({});
    await pump(tester, gate);
    expect(notice, findsNothing);
  });

  testWidgets('waits under the lock', (tester) async {
    setLocked(locked: true);
    await pump(tester, gate);
    expect(notice, findsNothing);
    expect(prefs.get(StorageKeys.autoStartTold), isNull);
  });

  testWidgets('shows after the PIN is typed', (tester) async {
    whenListen(
      lock,
      Stream.fromFuture(
        Future.delayed(
          const Duration(seconds: 5),
          () => const AppLockState(pinEnabled: true, locked: false),
        ),
      ),
      initialState: const AppLockState(pinEnabled: true, locked: true),
    );
    await pump(tester, gate);
    expect(notice, findsNothing);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(notice, findsOneWidget);
  });

  testWidgets('other makers see neither the notice nor the row', (
    tester,
  ) async {
    service = FakeAutoStartService(managed: false);
    await pump(tester, gate);
    expect(notice, findsNothing);
    await pump(tester, const Scaffold(body: AutoStartSection()));
    expect(notice, findsNothing);
  });

  testWidgets('the row opens the page every time', (tester) async {
    await pump(tester, const Scaffold(body: AutoStartSection()));
    await tester.tap(notice);
    await tester.tap(notice);
    expect(service.opened, 2);
  });
}
