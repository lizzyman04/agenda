// Source-text and API contract for the app lock platform setup.
//
// The biometric prompt theme, the USE_BIOMETRIC permission and the Face ID
// usage string can only be exercised on a device, so this pins the text that
// makes them work (same approach as
// test/infrastructure/notifications/manifest_contract_test.dart). The
// "API smoke" group compiles against the real local_auth 3.0.1,
// local_auth_android 2.0.8, flutter_secure_storage 10.0.0 and crypto 3.0.7
// symbols so later plans code against confirmed names. It makes no platform
// channel calls.

import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';

String _read(String path) {
  final file = File(path);
  expect(file.existsSync(), isTrue, reason: '$path must exist');
  return file.readAsStringSync();
}

bool _isComment(String line) => line.trimLeft().startsWith('#');

void main() {
  group('platform contract', () {
    late List<String> pubspecLines;
    late List<String> activeLines;

    setUpAll(() {
      pubspecLines = _read('pubspec.yaml').split('\n');
      activeLines = pubspecLines.where((l) => !_isComment(l)).toList();
    });

    test('Phase 5 packages are exact, uncommented pins', () {
      for (final pin in [
        'crypto: 3.0.7',
        'flutter_secure_storage: 10.0.0',
        'local_auth: 3.0.1',
        'local_auth_android: 2.0.8',
      ]) {
        expect(activeLines, contains('  $pin'), reason: pin);
      }
    });

    test('flutter_screen_lock appears only on a commented line', () {
      final hits = pubspecLines.where((l) => l.contains('flutter_screen_lock'));
      expect(hits, isNotEmpty);
      expect(hits.every(_isComment), isTrue, reason: hits.join('\n'));
    });

    test(
      'no network or telemetry package is a direct dependency (T-05-01)',
      () {
        final forbidden = RegExp(
          r'^\s+(http|dio|firebase_[a-z_]*|sentry_flutter|connectivity_plus):',
        );
        final hits = activeLines.where(forbidden.hasMatch).toList();
        expect(hits, isEmpty);
      },
    );

    test('manifest declares USE_BIOMETRIC', () {
      final manifest = _read('android/app/src/main/AndroidManifest.xml');
      expect(
        manifest,
        contains(
          '<uses-permission android:name="android.permission.USE_BIOMETRIC"/>',
        ),
      );
    });

    test('LaunchTheme and NormalTheme inherit AppCompat, light and night '
        '(T-05-02)', () {
      const expected = {
        'android/app/src/main/res/values/styles.xml':
            'Theme.AppCompat.Light.NoActionBar',
        'android/app/src/main/res/values-night/styles.xml':
            'Theme.AppCompat.NoActionBar',
      };
      for (final MapEntry(key: path, value: parent) in expected.entries) {
        final xml = _read(path);
        expect(
          RegExp(r'Theme\.AppCompat').allMatches(xml).length,
          2,
          reason: path,
        );
        for (final style in ['LaunchTheme', 'NormalTheme']) {
          expect(
            xml,
            contains('<style name="$style" parent="$parent">'),
            reason: '$path / $style',
          );
        }
        expect(xml, contains('@drawable/launch_background'), reason: path);
        expect(xml, contains('?android:colorBackground'), reason: path);
      }
    });

    test('Info.plist carries NSFaceIDUsageDescription', () {
      final plist = _read('ios/Runner/Info.plist');
      expect(
        plist,
        contains(
          '<key>NSFaceIDUsageDescription</key>\n'
          '\t<string>AGENDA uses Face ID to unlock the app instead of the '
          'PIN.</string>',
        ),
      );
    });

    test('MainActivity is still a FlutterFragmentActivity', () {
      final kt = _read(
        'android/app/src/main/kotlin/com/lizzyman04/agenda/MainActivity.kt',
      );
      expect(kt, contains('class MainActivity : FlutterFragmentActivity()'));
    });
  });

  group('app_privacy channel, Android', () {
    late String kt;

    setUpAll(() {
      kt = _read(
        'android/app/src/main/kotlin/com/lizzyman04/agenda/MainActivity.kt',
      );
    });

    test('MainActivity registers agenda/app_privacy with setSecure', () {
      expect(kt, contains('"agenda/app_privacy"'));
      expect(kt, contains('"setSecure"'));
    });

    test('setSecure adds and clears FLAG_SECURE (D-04, T-05-29)', () {
      expect(kt, contains('import android.view.WindowManager'));
      expect(
        kt,
        contains('window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)'),
      );
      expect(
        kt,
        contains('window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)'),
      );
    });

    test('a non-Boolean argument is rejected with result.error (T-05-30)', () {
      expect(kt, contains('call.arguments as? Boolean'));
      expect(kt, contains('result.error("bad_args", null, null)'));
    });

    test('the system_settings channel is still registered', () {
      expect(kt, contains('"agenda/system_settings"'));
      expect(kt, contains('super.configureFlutterEngine'));
    });
  });

  group('app_privacy channel, iOS', () {
    late String scene;
    late String app;

    setUpAll(() {
      scene = _read('ios/Runner/SceneDelegate.swift');
      app = _read('ios/Runner/AppDelegate.swift');
    });

    test('SceneDelegate declares PrivacyShield and the cover callbacks', () {
      expect(scene, contains('enum PrivacyShield'));
      expect(scene, contains('static var enabled = false'));
      expect(scene, contains('class SceneDelegate: FlutterSceneDelegate'));
      for (final callback in [
        'sceneWillResignActive',
        'sceneDidEnterBackground',
        'sceneDidBecomeActive',
      ]) {
        expect(scene, contains('func $callback('), reason: callback);
        expect(scene, contains('super.$callback(scene)'), reason: callback);
      }
    });

    test('the cover is opaque, sized to the window and gated (T-05-31)', () {
      expect(scene, contains('guard PrivacyShield.enabled, cover == nil'));
      expect(scene, contains('UIView(frame: window.bounds)'));
      expect(scene, contains('.systemBackground'));
      expect(scene, contains('[.flexibleWidth, .flexibleHeight]'));
      expect(scene, contains('removeFromSuperview()'));
    });

    test('AppDelegate answers setSecure on agenda/app_privacy', () {
      expect(app, contains('"agenda/app_privacy"'));
      expect(app, contains('case "setSecure":'));
      expect(app, contains('PrivacyShield.enabled = secure'));
      expect(app, contains('appPrivacyChannel = privacy'));
    });

    test('a non-Bool argument is rejected with FlutterError (T-05-30)', () {
      expect(app, contains('call.arguments as? Bool'));
      expect(
        app,
        contains('FlutterError(code: "bad_args", message: nil, details: nil)'),
      );
      expect(app, contains('FlutterMethodNotImplemented'));
    });
  });

  group('device_credential channel, Android', () {
    const dir = 'android/app/src/main/kotlin/com/lizzyman04/agenda';
    late String kt;

    setUpAll(() => kt = _read('$dir/DeviceCredentialPrompt.kt'));

    test('MainActivity registers agenda/device_credential', () {
      final main = _read('$dir/MainActivity.kt');
      expect(main, contains('"agenda/device_credential"'));
      expect(main, contains('DeviceCredentialPrompt(this)'));
      expect(kt, contains('"confirm"'));
      expect(kt, contains('result.error("bad_args", null, null)'));
    });

    test('API 30+: the device credential alone, and the type is checked '
        '(T-05-49)', () {
      expect(
        kt,
        contains(
          'setAllowedAuthenticators('
          'BiometricManager.Authenticators.DEVICE_CREDENTIAL)',
        ),
      );
      expect(kt, contains('AUTHENTICATION_RESULT_TYPE_DEVICE_CREDENTIAL'));
      expect(kt, isNot(contains('BIOMETRIC_WEAK')));
      expect(kt, isNot(contains('BIOMETRIC_STRONG')));
    });

    test('below API 30: refuses while a biometric may be enrolled '
        '(T-05-50)', () {
      expect(kt, contains('canAuthenticate()'));
      expect(kt, contains('hasEnrolledFingerprints()'));
      expect(kt, contains('registerForActivityResult('));
      final refusal = kt.indexOf('reply("unsupported")');
      final screen = kt.indexOf('createConfirmDeviceCredentialIntent(');
      expect(refusal, isNonNegative);
      expect(screen, greaterThan(refusal));
    });
  });

  group('device_credential channel, iOS', () {
    late String app;

    setUpAll(() => app = _read('ios/Runner/AppDelegate.swift'));

    test('AppDelegate answers confirm on agenda/device_credential', () {
      expect(app, contains('import LocalAuthentication'));
      expect(app, contains('import Security'));
      expect(app, contains('"agenda/device_credential"'));
      expect(app, contains('case "confirm":'));
      expect(app, contains('deviceCredentialChannel = credential'));
      expect(app, contains('credentialContext = context'));
    });

    test('the prompt allows the passcode alone (T-05-52)', () {
      expect(app, contains('SecAccessControlCreateWithFlags('));
      expect(app, contains('.devicePasscode, nil)'));
      expect(app, contains('context.evaluateAccessControl('));
      expect(app, contains('operation: .useItem'));
      expect(app, isNot(contains('evaluatePolicy(')));
      expect(app, isNot(contains('userPresence')));
      expect(app, isNot(contains('.biometry')));
    });
  });

  group('API smoke', () {
    test('local_auth 3.0.1 surface', () {
      final auth = LocalAuthentication();
      expect(auth, isA<LocalAuthentication>());

      // authenticate() named parameters, referenced without invoking the
      // platform channel.
      expect(
        auth.authenticate,
        isA<
          Future<bool> Function({
            required String localizedReason,
            Iterable<AuthMessages> authMessages,
            bool biometricOnly,
            bool sensitiveTransaction,
            bool persistAcrossBackgrounding,
          })
        >(),
      );

      const codes = [
        LocalAuthExceptionCode.userCanceled,
        LocalAuthExceptionCode.noCredentialsSet,
        LocalAuthExceptionCode.noBiometricsEnrolled,
        LocalAuthExceptionCode.noBiometricHardware,
        LocalAuthExceptionCode.temporaryLockout,
        LocalAuthExceptionCode.biometricLockout,
      ];
      expect(codes.toSet(), hasLength(6));

      const error = LocalAuthException(
        code: LocalAuthExceptionCode.userCanceled,
      );
      expect(error.code, LocalAuthExceptionCode.userCanceled);
      expect(BiometricType.values, contains(BiometricType.strong));
    });

    test('local_auth_android 2.0.8 AndroidAuthMessages', () {
      const messages = AndroidAuthMessages(
        signInTitle: 't',
        signInHint: 'h',
        cancelButton: 'c',
      );
      expect(messages.signInTitle, 't');
      expect(messages.signInHint, 'h');
      expect(messages.cancelButton, 'c');
      expect(messages, isA<AuthMessages>());
    });

    test(
      'flutter_secure_storage 10.0.0 round-trip on the mock store',
      () async {
        FlutterSecureStorage.setMockInitialValues({});
        const storage = FlutterSecureStorage(
          // Explicit on purpose: later plans construct AndroidOptions() and
          // must know resetOnError defaults to true in 10.0.0 (Pitfall 5).
          // ignore: avoid_redundant_argument_values, use_named_constants
          aOptions: AndroidOptions(),
          iOptions: IOSOptions(
            accessibility: KeychainAccessibility.first_unlock_this_device,
          ),
        );

        await storage.write(key: 'k', value: 'v');
        expect(await storage.read(key: 'k'), 'v');
        await storage.delete(key: 'k');
        expect(await storage.read(key: 'k'), isNull);
      },
    );

    test('crypto 3.0.7 Hmac(sha256)', () {
      final digest = Hmac(sha256, utf8.encode('k')).convert(utf8.encode('m'));
      expect(digest.bytes, hasLength(32));
      // RFC 2104 HMAC-SHA256(key "k", message "m"), checked with python hmac.
      expect(
        digest.toString(),
        'b60090e3052297aeb5a080889ce2fc4bca957e756faeb4df7d31800ca1e771ec',
      );
    });
  });
}
