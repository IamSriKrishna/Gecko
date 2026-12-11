import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/bloc/display_currency_event.dart';
import 'package:gecko/core/bloc/display_currency_state.dart';
import 'package:gecko/core/cache/display_currency_data_source.dart';

class DisplayCurrencyBloc
    extends Bloc<DisplayCurrencyEvent, DisplayCurrencyState> {
  DisplayCurrencyBloc(this._dataSource) : super(const DisplayCurrencyState()) {
    on<LoadDisplayCurrency>(_onLoad);
    on<SetDisplayCurrency>(_onSet);
  }

  final DisplayCurrencyDataSource _dataSource;

  Future<void> _onLoad(
    LoadDisplayCurrency event,
    Emitter<DisplayCurrencyState> emit,
  ) async {
    final currencyCode = await _dataSource.getCurrencyCode();
    emit(state.copyWith(currencyCode: currencyCode));
  }

  Future<void> _onSet(
    SetDisplayCurrency event,
    Emitter<DisplayCurrencyState> emit,
  ) async {
    await _dataSource.setCurrencyCode(event.currencyCode);
    emit(state.copyWith(currencyCode: event.currencyCode));
  }
}
