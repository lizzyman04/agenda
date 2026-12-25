// DeviceCredentialChannel (D-06, T-05-51): the names match the native hosts,
// two fixed strings go out, and only the exact reply 'success' is a success.

import 'dart:io';

import 'package:agenda/domain/lock/device_auth_gateway.dart';
import 'package:agenda/infrastructure/lock/device_credential_channel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/lock_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(deviceCredentialChannelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final calls = <MethodCall>[];

  void answer(Object? Function() reply) =>
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return reply();
      });

  Future<DeviceAuthResult> confirm() =>
      const DeviceCredentialChannel().confirm(fakeAuthPrompt);

  setUp(() {
    calls.clear();
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
    debugDefaultTargetPlatformOverride = null;
  });

  test('the channel and method names match both native hosts', () {
    for (final path in [
      'android/app/src/main/kotlin/com/lizzyman04/agenda/MainActivity.kt',
      'ios/Runner/AppDelegate.swift',
    ]) {
      final source = File(path).readAsStringSync();
      expect(source, contains('"$deviceCredentialChannelName"'), reason: path);
    }
    expect(confirmCredentialMethod, 'confirm');
  });

  test('sends the title and the reason, never the biometric hint', () async {
    answer(() => 'success');
    await confirm();
    expect(calls.single.method, 'confirm');
    expect(calls.single.arguments, {'title': 'title', 'reason': 'reason'});
  });

  const replies = <Object?, DeviceAuthResult>{
    'success': DeviceAuthResult.success,
    'cancelled': DeviceAuthResult.cancelled,
    'noCredential': DeviceAuthResult.noDeviceCredential,
    'unsupported': DeviceAuthResult.credentialOnlyUnavailable,
    'SUCCESS': DeviceAuthResult.cancelled,
    true: DeviceAuthResult.cancelled,
    null: DeviceAuthResult.cancelled,
  };
  for (final MapEntry(key: reply, value: expected) in replies.entries) {
    test('reply $reply -> ${expected.name}', () async {
      answer(() => reply);
      expect(await confirm(), expected);
    });
  }

  test('iOS uses the same channel', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    answer(() => 'success');
    expect(await confirm(), DeviceAuthResult.success);
  });

  test('an exception or a missing handler is cancelled', () async {
    answer(() => throw PlatformException(code: 'bad_args'));
    expect(await confirm(), DeviceAuthResult.cancelled);
    messenger.setMockMethodCallHandler(channel, null);
    expect(await confirm(), DeviceAuthResult.cancelled);
  });

  test('any other platform is cancelled without a call', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    answer(() => 'success');
    expect(await confirm(), DeviceAuthResult.cancelled);
    expect(calls, isEmpty);
  });
}
