import 'package:agenda/core/constants/storage_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Whether a PIN is configured, read the same way by startup and by the
/// lock cubit (DATA-05).
///
/// Absent means no PIN. A value that cannot be read as a bool counts as
/// true: the fail-closed answer locks the app and keeps the window shield
/// on. Never throws.
bool readPinConfigured(SharedPreferences prefs) {
  try {
    return prefs.getBool(StorageKeys.pinConfigured) ?? false;
  } on Object {
    return true;
  }
}
