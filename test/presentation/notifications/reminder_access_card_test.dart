import 'package:agenda/application/notifications/reminder_access_cubit.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/domain/notifications/notification_permission_service.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:agenda/presentation/notifications/widgets/reminder_access_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../infrastructure/notifications/fake_notification_gateway.dart';
import '../../support/app_fonts.dart';
import '../../support/screen_check.dart';

void main() {
  setUpAll(loadAppFonts);

  late FakeNotificationPermissionService permissions;
  late SharedPreferences prefs;
  final off = find.text('As notificações estão desativadas');
  final exact = find.text('Horários exatos dos lembretes');

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    permissions = FakeNotificationPermissionService();
  });

  Future<void> pump(WidgetTester tester, {double text = 1}) async {
    tester.view.physicalSize = const Size(320, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => ReminderAccessCubit(permissions, prefs),
        child: MaterialApp(
          theme: AgendaTheme.light,
          locale: const Locale('pt', 'BR'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MediaQuery(
            data: MediaQueryData(
              size: const Size(320, 900),
              textScaler: TextScaler.linear(text),
            ),
            child: const Scaffold(
              body: SingleChildScrollView(child: ReminderAccessCard()),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('offers the permission and goes away once allowed', (
    tester,
  ) async {
    await pump(tester);
    expect(off, findsOneWidget);
    await tester.tap(find.text('Permitir notificações'));
    await tester.pumpAndSettle();
    expect(permissions.notificationRequests, 1);
    expect(off, findsNothing);
  });

  testWidgets('"not now" puts it away', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Agora não'));
    await tester.pumpAndSettle();
    expect(off, findsNothing);
    expect(permissions.notificationRequests, 0);
  });

  testWidgets('notices on return what was allowed in the system', (
    tester,
  ) async {
    permissions
      ..permission = NotificationPermission.granted
      ..exact = false;
    await pump(tester);
    expect(exact, findsOneWidget);
    permissions.exact = true;
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(exact, findsNothing);
  });

  testWidgets('fits a small screen with large text', (tester) async {
    await pump(tester, text: 2);
    expect(await screenProblems(tester, 'card'), isEmpty);
  });
}
