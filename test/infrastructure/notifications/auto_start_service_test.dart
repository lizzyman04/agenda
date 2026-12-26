import 'dart:io';

import 'package:agenda/infrastructure/lock/excursion_guard_impl.dart';
import 'package:agenda/infrastructure/notifications/gateway/auto_start_service_impl.dart';
import 'package:agenda/infrastructure/notifications/gateway/notification_permission_service_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(systemSettingsChannelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late List<String> calls;
  late AutoStartServiceImpl service;

  void answer(Object? Function() reply) =>
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call.method);
        return reply();
      });

  setUp(() {
    calls = [];
    service = AutoStartServiceImpl(ExcursionGuardImpl());
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    messenger.setMockMethodCallHandler(channel, null);
  });

  test('passes the answers of the platform on', () async {
    answer(() => true);
    expect(await service.isManaged(), isTrue);
    expect(await service.openSettings(), isTrue);
    expect(calls, [autoStartManagedMethod, openAutoStartSettingsMethod]);
  });

  test('no answer, an error or no handler count as false', () async {
    answer(() => null);
    expect(await service.isManaged(), isFalse);
    answer(() => throw PlatformException(code: 'boom'));
    expect(await service.openSettings(), isFalse);
    messenger.setMockMethodCallHandler(channel, null);
    expect(await service.isManaged(), isFalse);
  });

  test('iOS answers false without a channel call', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    answer(() => true);
    expect(await service.isManaged(), isFalse);
    expect(await service.openSettings(), isFalse);
    expect(calls, isEmpty);
  });

  test('Kotlin answers the same method names', () {
    final kotlin =
        File(
          'android/app/src/main/kotlin/com/lizzyman04/agenda/MainActivity.kt',
        ).readAsStringSync();
    expect(kotlin, contains('"$autoStartManagedMethod"'));
    expect(kotlin, contains('"$openAutoStartSettingsMethod"'));
  });
}
