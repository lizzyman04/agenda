import 'package:agenda/application/notifications/reminder_access_cubit.dart';
import 'package:agenda/core/constants/storage_keys.dart';
import 'package:agenda/domain/notifications/notification_permission_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../infrastructure/notifications/fake_notification_gateway.dart';

void main() {
  late FakeNotificationPermissionService permissions;
  late SharedPreferences prefs;
  late DateTime now;
  late ReminderAccessCubit cubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    permissions = FakeNotificationPermissionService();
    now = DateTime(2026, 12, 30, 9);
    cubit = ReminderAccessCubit(permissions, prefs, clock: () => now);
  });

  tearDown(() => cubit.close());

  test('reports the refused permission before the exact alarms', () async {
    permissions.exact = false;
    await cubit.refresh();
    expect(cubit.state, ReminderAccess.notificationsOff);

    permissions.permission = NotificationPermission.granted;
    await cubit.refresh();
    expect(cubit.state, ReminderAccess.exactAlarmsOff);

    permissions.exact = true;
    await cubit.refresh();
    expect(cubit.state, ReminderAccess.ok);
  });

  test('the first refusal only closes the dialog', () async {
    permissions.grantOnRequest = false;
    await cubit.refresh();
    await cubit.allow();
    expect(permissions.notificationRequests, 1);
    expect(permissions.openSettingsCalls, 0);
    expect(cubit.state, ReminderAccess.notificationsOff);
    expect(prefs.getBool(StorageKeys.notifPermissionAsked), isTrue);
  });

  test('a user who refused before is taken to the system settings', () async {
    await prefs.setBool(StorageKeys.notifPermissionAsked, true);
    permissions.grantOnRequest = false;
    await cubit.refresh();
    await cubit.allow();
    expect(permissions.openSettingsCalls, 1);
  });

  test('allowing clears the card', () async {
    await cubit.refresh();
    await cubit.allow();
    expect(cubit.state, ReminderAccess.ok);
    expect(permissions.openSettingsCalls, 0);
  });

  test('exact alarms open their own system screen', () async {
    permissions
      ..permission = NotificationPermission.granted
      ..exact = false;
    await cubit.refresh();
    await cubit.allow();
    expect(permissions.exactAlarmRequests, 1);
    expect(permissions.notificationRequests, 0);
  });

  test('"not now" hides the card for seven days', () async {
    await cubit.refresh();
    await cubit.later();
    expect(cubit.state, ReminderAccess.ok);

    now = now.add(const Duration(days: 6, hours: 23));
    await cubit.refresh();
    expect(cubit.state, ReminderAccess.ok);

    now = now.add(const Duration(hours: 1));
    await cubit.refresh();
    expect(cubit.state, ReminderAccess.notificationsOff);
  });
}
