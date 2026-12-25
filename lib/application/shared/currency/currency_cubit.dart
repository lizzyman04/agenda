import 'package:agenda/core/constants/currencies.dart';
import 'package:agenda/core/constants/storage_keys.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The one currency of the app (D-14).
///
/// It only changes the symbol: amounts are never converted.
@injectable
class CurrencyCubit extends Cubit<Currency> {
  CurrencyCubit(this._prefs)
    : super(Currencies.byCode(_prefs.get(StorageKeys.currency)));

  final SharedPreferences _prefs;

  /// Applies [currency] at once, then stores it.
  Future<void> choose(Currency currency) async {
    emit(currency);
    await _prefs.setString(StorageKeys.currency, currency.code);
  }
}
