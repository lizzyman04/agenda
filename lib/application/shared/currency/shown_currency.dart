import 'package:agenda/core/constants/currencies.dart';
import 'package:equatable/equatable.dart';

/// The chosen currency and how amounts show it.
class ShownCurrency extends Equatable {
  const ShownCurrency(
    this.currency, {
    this.asCode = false,
    this.after = false,
  });

  final Currency currency;

  /// Shows MZN instead of MT.
  final bool asCode;

  /// Shows it on the right of the amount.
  final bool after;

  String get code => currency.code;

  /// What is written next to the amount.
  String get symbol => asCode ? currency.code : currency.symbol;

  @override
  List<Object?> get props => [currency.code, asCode, after];
}
