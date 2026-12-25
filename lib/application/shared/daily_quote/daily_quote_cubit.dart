import 'package:agenda/core/constants/storage_keys.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Whether the app opens with a quote, and whether today's was seen (UX-10).
///
/// The state is the user's choice, on until switched off.
@injectable
class DailyQuoteCubit extends Cubit<bool> {
  DailyQuoteCubit(this._prefs)
    : super(_prefs.get(StorageKeys.dailyQuoteEnabled) != false);

  final SharedPreferences _prefs;

  /// The day a quote belongs to. It starts at 05:00, so someone still up
  /// after midnight does not get a second one.
  static DateTime dayOf(DateTime now) =>
      DateTime(now.year, now.month, now.day - (now.hour < 5 ? 1 : 0));

  static String _key(DateTime now) =>
      dayOf(now).toIso8601String().substring(0, 10);

  /// Whether the quote of this day still has to be shown.
  bool isDue(DateTime now) =>
      state && _prefs.get(StorageKeys.dailyQuoteShownOn) != _key(now);

  /// Remembers that the quote of this day was shown.
  Future<void> markShown(DateTime now) =>
      _prefs.setString(StorageKeys.dailyQuoteShownOn, _key(now));

  /// Applies the choice at once, then stores it.
  Future<void> setEnabled({required bool enabled}) async {
    emit(enabled);
    await _prefs.setBool(StorageKeys.dailyQuoteEnabled, enabled);
  }
}
