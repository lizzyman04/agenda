import 'package:agenda/domain/lock/device_auth_gateway.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Platform channel for the credential-only check; the Kotlin and Swift
/// handlers must use the same names (pinned by
/// device_credential_channel_test and lock_platform_contract_test).
const String deviceCredentialChannelName = 'agenda/device_credential';

/// The channel method that shows the check. Its argument is a map with a
/// `title` and a `reason`; the native side rejects anything else.
const String confirmCredentialMethod = 'confirm';

/// Asks the OS for the device PIN, pattern or password alone, which
/// `local_auth` cannot do (D-06).
///
/// Fails closed: only the exact reply `success` is a success. An unknown
/// reply, no reply, an exception or another platform keeps the lock.
class DeviceCredentialChannel {
  const DeviceCredentialChannel();

  static const MethodChannel _channel = MethodChannel(
    deviceCredentialChannelName,
  );

  Future<DeviceAuthResult> confirm(DeviceAuthPrompt prompt) async {
    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS) {
      return DeviceAuthResult.cancelled;
    }
    try {
      final reply = await _channel.invokeMethod<Object>(
        confirmCredentialMethod,
        {'title': prompt.title, 'reason': prompt.reason},
      );
      return switch (reply) {
        'success' => DeviceAuthResult.success,
        'noCredential' => DeviceAuthResult.noDeviceCredential,
        'unsupported' => DeviceAuthResult.credentialOnlyUnavailable,
        _ => DeviceAuthResult.cancelled,
      };
    } on Object {
      return DeviceAuthResult.cancelled;
    }
  }
}
