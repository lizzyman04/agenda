import 'package:agenda/domain/lock/excursion_guard.dart';
import 'package:agenda/domain/notifications/auto_start_service.dart';
import 'package:agenda/infrastructure/notifications/gateway/notification_permission_service_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

/// The channel methods of [AutoStartServiceImpl]; the Kotlin handler must use
/// the same names.
const String autoStartManagedMethod = 'autoStartManaged';
const String openAutoStartSettingsMethod = 'openAutoStartSettings';

/// [AutoStartService] over the system settings channel.
@LazySingleton(as: AutoStartService)
class AutoStartServiceImpl implements AutoStartService {
  AutoStartServiceImpl(this._guard);

  static const MethodChannel _channel = MethodChannel(
    systemSettingsChannelName,
  );

  final ExcursionGuard _guard;

  @override
  Future<bool> isManaged() => _ask(
    () => _channel.invokeMethod<bool>(autoStartManagedMethod),
  );

  @override
  Future<bool> openSettings() => _ask(
    () => _guard.run<bool?>(
      () => _channel.invokeMethod<bool>(openAutoStartSettingsMethod),
    ),
  );

  Future<bool> _ask(Future<bool?> Function() call) async {
    if (defaultTargetPlatform != TargetPlatform.android) return false;
    try {
      return await call() ?? false;
    } on Object {
      return false;
    }
  }
}
