import 'package:agenda/core/constants/storage_keys.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Whether amounts are hidden on screen (UX-08).
///
/// Read on construction, so a hidden balance is never drawn first and then
/// covered. A convenience against glances, not a security feature: the PIN is.
@injectable
class HideAmountsCubit extends Cubit<bool> {
  HideAmountsCubit(this._prefs)
    : super(_prefs.get(StorageKeys.hideAmounts) == true);

  final SharedPreferences _prefs;

  /// Applies the other choice at once, then stores it.
  Future<void> toggle() async {
    emit(!state);
    await _prefs.setBool(StorageKeys.hideAmounts, state);
  }
}
