import 'package:sembast/sembast.dart';

class DisplayCurrencyDataSource {
  DisplayCurrencyDataSource({required this.database});

  final Database database;
  final StoreRef<String, Map<String, Object?>> _store = stringMapStoreFactory
      .store('app_settings');

  static const _currencyRecordKey = 'display_currency';
  static const defaultCurrencyCode = 'USD';
  static const supportedCurrencyCodes = {'USD', 'INR'};

  Future<String> getCurrencyCode() async {
    final stored = await _store.record(_currencyRecordKey).get(database);
    if (stored == null) return defaultCurrencyCode;

    final currencyCode = stored['code'];
    if (currencyCode is! String ||
        !supportedCurrencyCodes.contains(currencyCode)) {
      throw const FormatException('Stored display currency is invalid.');
    }
    return currencyCode;
  }

  Future<void> setCurrencyCode(String currencyCode) async {
    if (!supportedCurrencyCodes.contains(currencyCode)) {
      throw ArgumentError.value(
        currencyCode,
        'currencyCode',
        'Supported currencies are USD and INR.',
      );
    }
    await _store.record(_currencyRecordKey).put(database, {
      'code': currencyCode,
    });
  }
}
