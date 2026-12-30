import 'dart:io';

import 'package:agenda/infrastructure/help/guide_channel.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(helpChannelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('only the language is sent', () async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return true;
    });
    expect(await GuideChannel().open(portuguese: true), isTrue);
    expect(calls.single.method, openGuidesMethod);
    expect(calls.single.arguments, isTrue);
  });

  test('without a browser or a handler it is false', () async {
    expect(await GuideChannel().open(portuguese: false), isFalse);
  });

  test('both platforms answer with the same names and address', () {
    for (final path in [
      'android/app/src/main/kotlin/com/lizzyman04/agenda/MainActivity.kt',
      'ios/Runner/AppDelegate.swift',
    ]) {
      final source = File(path).readAsStringSync();
      expect(source, contains('"$helpChannelName"'), reason: path);
      expect(source, contains('"$openGuidesMethod"'), reason: path);
      expect(
        source,
        contains('https://lizzyman04.com/agenda/'),
        reason: path,
      );
    }
  });
}
