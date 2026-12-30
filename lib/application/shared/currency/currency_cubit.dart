import 'package:agenda/application/shared/currency/shown_currency.dart';
import 'package:agenda/core/constants/currencies.dart';
import 'package:agenda/core/constants/storage_keys.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The one currency of the app (D-14) and how it is written.
///
/// It only changes the look: amounts are never converted.
@injectable
class CurrencyCubit extends Cubit<ShownCurrency> {
  CurrencyCubit(this._prefs)
    : super(
        ShownCurrency(
          Currencies.byCode(_prefs.get(StorageKeys.currency)),
          asCode: _prefs.get(StorageKeys.currencyAsCode) == true,
          after: _prefs.get(StorageKeys.currencyAfter) == true,
        ),
      );

  final SharedPreferences _prefs;

  /// Applies [currency] at once, then stores it.
  Future<void> choose(Currency currency) async {
    emit(ShownCurrency(currency, asCode: state.asCode, after: state.after));
    await _prefs.setString(StorageKeys.currency, currency.code);
  }

  /// Shows the ISO code or the symbol.
  Future<void> showCode({required bool asCode}) async {
    emit(ShownCurrency(state.currency, asCode: asCode, after: state.after));
    await _prefs.setBool(StorageKeys.currencyAsCode, asCode);
  }

  /// Puts the currency after the amount or before it.
  Future<void> placeAfter({required bool after}) async {
    emit(ShownCurrency(state.currency, asCode: state.asCode, after: after));
    await _prefs.setBool(StorageKeys.currencyAfter, after);
  }
}
