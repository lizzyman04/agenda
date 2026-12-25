import 'package:agenda/core/constants/storage_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The chosen appearance (UX-07): light, dark or the device's own setting.
///
/// Read on construction, so the first frame already has the right colours.
/// Nothing stored, or an unknown value, means [ThemeMode.system].
@injectable
class AppearanceCubit extends Cubit<ThemeMode> {
  AppearanceCubit(this._prefs) : super(_stored(_prefs));

  final SharedPreferences _prefs;

  static ThemeMode _stored(SharedPreferences prefs) {
    final name = prefs.get(StorageKeys.appearance);
    return ThemeMode.values.where((m) => m.name == name).firstOrNull ??
        ThemeMode.system;
  }

  /// Persists [mode] by name, then applies it.
  Future<void> setMode(ThemeMode mode) async {
    await _prefs.setString(StorageKeys.appearance, mode.name);
    emit(mode);
  }
}
