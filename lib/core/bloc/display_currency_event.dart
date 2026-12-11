import 'package:equatable/equatable.dart';

abstract class DisplayCurrencyEvent extends Equatable {
  const DisplayCurrencyEvent();

  @override
  List<Object?> get props => [];
}

class LoadDisplayCurrency extends DisplayCurrencyEvent {
  const LoadDisplayCurrency();
}

class SetDisplayCurrency extends DisplayCurrencyEvent {
  const SetDisplayCurrency(this.currencyCode);

  final String currencyCode;

  @override
  List<Object?> get props => [currencyCode];
}
