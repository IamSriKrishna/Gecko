import 'package:equatable/equatable.dart';

class DisplayCurrencyState extends Equatable {
  const DisplayCurrencyState({this.currencyCode = 'USD'});

  final String currencyCode;

  DisplayCurrencyState copyWith({String? currencyCode}) =>
      DisplayCurrencyState(currencyCode: currencyCode ?? this.currencyCode);

  @override
  List<Object?> get props => [currencyCode];
}
