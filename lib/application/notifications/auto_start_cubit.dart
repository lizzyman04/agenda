import 'package:agenda/core/constants/storage_keys.dart';
import 'package:agenda/domain/notifications/auto_start_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Whether this device may drop the reminders of a closed app, and whether
/// the user was told (NOTF-09).
///
/// The state is true on the makers known for it. The user is told once, and
/// only after a reminder exists.
@injectable
class AutoStartCubit extends Cubit<bool> {
  AutoStartCubit(this._service, this._prefs) : super(false);

  final AutoStartService _service;
  final SharedPreferences _prefs;

  Future<void> start() async {
    final managed = await _service.isManaged();
    if (!isClosed) emit(managed);
  }

  /// Whether to tell the user now. The notification permission is asked for
  /// with the first reminder, so its flag says that one exists.
  bool get isDue =>
      state &&
      _prefs.get(StorageKeys.notifPermissionAsked) == true &&
      _prefs.get(StorageKeys.autoStartTold) != true;

  Future<void> markTold() => _prefs.setBool(StorageKeys.autoStartTold, true);

  Future<void> openSettings() => _service.openSettings();
}
