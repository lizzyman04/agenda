import 'package:agenda/domain/help/guide_opener.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

/// Platform channel that opens the guides; the Kotlin and Swift handlers must
/// use the same names (pinned by guide_channel_test).
const String helpChannelName = 'agenda/help';

/// The channel method. Its single argument is a bool, true for Portuguese:
/// the address is fixed on the native side.
const String openGuidesMethod = 'openGuides';

/// [GuideOpener] over the `agenda/help` method channel.
@LazySingleton(as: GuideOpener)
class GuideChannel implements GuideOpener {
  static const MethodChannel _channel = MethodChannel(helpChannelName);

  @override
  Future<bool> open({required bool portuguese}) async {
    try {
      return await _channel.invokeMethod<bool>(openGuidesMethod, portuguese) ??
          false;
    } on Object {
      return false;
    }
  }
}
