import 'package:agenda/core/constants/storage_keys.dart';
import 'package:agenda/domain/notifications/notification_permission_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// What keeps reminders from arriving on time, worst first.
enum ReminderAccess { ok, notificationsOff, exactAlarmsOff }

/// Watches the system permissions reminders need, for the card on Hoje
/// (NOTF-09).
///
/// The state is [ReminderAccess.ok] until the first [refresh], and while the
/// user has put the card away.
@injectable
class ReminderAccessCubit extends Cubit<ReminderAccess> {
  ReminderAccessCubit(
    this._permissions,
    this._prefs, {
    @ignoreParam DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       super(ReminderAccess.ok);

  /// How long "not now" hides the card.
  static const Duration hiddenFor = Duration(days: 7);

  final NotificationPermissionService _permissions;
  final SharedPreferences _prefs;
  final DateTime Function() _clock;

  /// Reads the permissions again; called on every return to the app.
  Future<void> refresh() async {
    final access = await _read();
    if (!isClosed) emit(access);
  }

  Future<ReminderAccess> _read() async {
    final hiddenUntil = _prefs.getInt(StorageKeys.reminderCardHiddenUntil) ?? 0;
    if (_clock().millisecondsSinceEpoch < hiddenUntil) return ReminderAccess.ok;
    final permission = await _permissions.notificationPermission();
    if (permission != NotificationPermission.granted) {
      return ReminderAccess.notificationsOff;
    }
    return await _permissions.canScheduleExact()
        ? ReminderAccess.ok
        : ReminderAccess.exactAlarmsOff;
  }

  /// Asks the system for what is missing.
  ///
  /// Android stops showing its dialog after a refusal, so when the user was
  /// asked before and it is still refused, the system settings open instead.
  Future<void> allow() async {
    switch (state) {
      case ReminderAccess.ok:
        return;
      case ReminderAccess.notificationsOff:
        const key = StorageKeys.notifPermissionAsked;
        final askedBefore = _prefs.getBool(key) ?? false;
        await _prefs.setBool(key, true);
        final result = await _permissions.requestNotificationPermission();
        if (result != NotificationPermission.granted && askedBefore) {
          await _permissions.openNotificationSettings();
        }
      case ReminderAccess.exactAlarmsOff:
        await _permissions.requestExactAlarmPermission();
    }
    await refresh();
  }

  /// Hides the card for [hiddenFor].
  Future<void> later() async {
    await _prefs.setInt(
      StorageKeys.reminderCardHiddenUntil,
      _clock().add(hiddenFor).millisecondsSinceEpoch,
    );
    if (!isClosed) emit(ReminderAccess.ok);
  }
}
