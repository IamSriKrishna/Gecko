import 'package:sembast/sembast.dart';

class WalletDataSource {
  WalletDataSource({required this.database});

  final Database database;
  final StoreRef<String, Map<String, Object?>> _store = stringMapStoreFactory
      .store('wallet');
  static const _balanceRecordKey = 'balance';
  static const _initialBalance = 100.0;

  Future<double> getBalance() async {
    final record = _store.record(_balanceRecordKey);
    final stored = await record.get(database);
    if (stored == null) {
      await record.put(database, {'amount': _initialBalance});
      return _initialBalance;
    }

    final amount = stored['amount'];
    if (amount is! num || !amount.isFinite || amount < 0) {
      throw const FormatException('Stored wallet balance is invalid.');
    }
    return amount.toDouble();
  }

  Future<double> adjustBalance(double delta) {
    if (!delta.isFinite) {
      throw ArgumentError.value(delta, 'delta', 'Must be a finite amount.');
    }

    final record = _store.record(_balanceRecordKey);
    return database.transaction((transaction) async {
      final stored = await record.get(transaction);
      final storedAmount = stored?['amount'];
      if (stored != null &&
          (storedAmount is! num ||
              !storedAmount.isFinite ||
              storedAmount < 0)) {
        throw const FormatException('Stored wallet balance is invalid.');
      }
      final current = stored == null
          ? _initialBalance
          : (storedAmount as num).toDouble();
      final updated = (current + delta).clamp(0, double.infinity).toDouble();
      await record.put(transaction, {'amount': updated});
      return updated;
    });
  }
}
