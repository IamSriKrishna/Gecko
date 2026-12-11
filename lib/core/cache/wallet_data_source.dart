import 'package:sembast/sembast.dart';

class WalletDataSource {
  WalletDataSource({required this.database});

  final Database database;
  final StoreRef<String, Map<String, Object?>> _store = stringMapStoreFactory
      .store('wallet');
  static const _balanceRecordKey = 'balance';
  static const _holdingsRecordKey = 'holdings';
  static const _initialBalance = 100.0;

  Future<WalletPortfolio> getPortfolio() async {
    final balanceRecord = _store.record(_balanceRecordKey);
    final holdingsRecord = _store.record(_holdingsRecordKey);

    return database.transaction((transaction) async {
      final storedBalance = await balanceRecord.get(transaction);
      final balance = _readBalance(storedBalance);
      if (storedBalance == null) {
        await balanceRecord.put(transaction, {'amount': _initialBalance});
      }

      final storedHoldings = await holdingsRecord.get(transaction);
      final holdings = _readHoldings(storedHoldings?['assets']);
      if (storedHoldings == null) {
        await holdingsRecord.put(transaction, {'assets': <String, double>{}});
      }
      return WalletPortfolio(balance: balance, holdings: holdings);
    });
  }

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
      final current = _readBalance(stored);
      final updated = (current + delta).clamp(0, double.infinity).toDouble();
      await record.put(transaction, {'amount': updated});
      return updated;
    });
  }

  Future<WalletPortfolio> tradeCoin({
    required String coinId,
    required double usdAmount,
    required double coinPrice,
    required bool isBuy,
  }) async {
    if (coinId.isEmpty ||
        !usdAmount.isFinite ||
        usdAmount <= 0 ||
        !coinPrice.isFinite ||
        coinPrice <= 0) {
      throw ArgumentError(
        'A trade requires a coin and positive finite amounts.',
      );
    }

    final balanceRecord = _store.record(_balanceRecordKey);
    final holdingsRecord = _store.record(_holdingsRecordKey);

    return database.transaction((transaction) async {
      final storedBalance = await balanceRecord.get(transaction);
      final balance = _readBalance(storedBalance);
      final storedHoldings = await holdingsRecord.get(transaction);
      final holdings = _readHoldings(storedHoldings?['assets']);
      final coinQuantity = usdAmount / coinPrice;
      final currentQuantity = holdings[coinId] ?? 0;

      late final double updatedBalance;
      if (isBuy) {
        if (usdAmount > balance) {
          throw StateError('Insufficient wallet balance.');
        }
        updatedBalance = balance - usdAmount;
        holdings[coinId] = currentQuantity + coinQuantity;
      } else {
        if (coinQuantity > currentQuantity + 1e-12) {
          throw StateError('Insufficient coin balance to sell this amount.');
        }
        final executedQuantity = coinQuantity.clamp(0, currentQuantity);
        final executedUsdAmount = executedQuantity * coinPrice;
        updatedBalance = balance + executedUsdAmount;
        final remainingQuantity = currentQuantity - executedQuantity;
        if (remainingQuantity <= 0.000000000001) {
          holdings.remove(coinId);
        } else {
          holdings[coinId] = remainingQuantity;
        }
      }

      await balanceRecord.put(transaction, {'amount': updatedBalance});
      await holdingsRecord.put(transaction, {'assets': holdings});
      return WalletPortfolio(
        balance: updatedBalance,
        holdings: Map.unmodifiable(holdings),
      );
    });
  }

  Future<WalletPortfolio> swapCoins({
    required String sourceCoinId,
    required String destinationCoinId,
    required double sourceQuantity,
    required double sourceCoinPrice,
    required double destinationCoinPrice,
  }) async {
    if (sourceCoinId.isEmpty ||
        destinationCoinId.isEmpty ||
        sourceCoinId == destinationCoinId ||
        !sourceQuantity.isFinite ||
        sourceQuantity <= 0 ||
        !sourceCoinPrice.isFinite ||
        sourceCoinPrice <= 0 ||
        !destinationCoinPrice.isFinite ||
        destinationCoinPrice <= 0) {
      throw ArgumentError(
        'A swap requires different coins and positive finite quantities and prices.',
      );
    }

    final balanceRecord = _store.record(_balanceRecordKey);
    final holdingsRecord = _store.record(_holdingsRecordKey);
    return database.transaction((transaction) async {
      final storedBalance = await balanceRecord.get(transaction);
      final balance = _readBalance(storedBalance);
      if (storedBalance == null) {
        await balanceRecord.put(transaction, {'amount': _initialBalance});
      }

      final storedHoldings = await holdingsRecord.get(transaction);
      final holdings = _readHoldings(storedHoldings?['assets']);
      final availableSource = holdings[sourceCoinId] ?? 0;
      if (sourceQuantity > availableSource + 1e-12) {
        throw StateError('Insufficient $sourceCoinId balance to swap.');
      }

      final destinationQuantity =
          sourceQuantity * sourceCoinPrice / destinationCoinPrice;
      if (!destinationQuantity.isFinite || destinationQuantity <= 0) {
        throw StateError('The swap could not produce a valid amount.');
      }

      final remainingSource = availableSource - sourceQuantity;
      if (remainingSource <= 1e-12) {
        holdings.remove(sourceCoinId);
      } else {
        holdings[sourceCoinId] = remainingSource;
      }
      holdings[destinationCoinId] =
          (holdings[destinationCoinId] ?? 0) + destinationQuantity;

      await holdingsRecord.put(transaction, {'assets': holdings});
      return WalletPortfolio(
        balance: balance,
        holdings: Map.unmodifiable(holdings),
      );
    });
  }

  double _readBalance(Map<String, Object?>? stored) {
    if (stored == null) return _initialBalance;
    final amount = stored['amount'];
    if (amount is! num || !amount.isFinite || amount < 0) {
      throw const FormatException('Stored wallet balance is invalid.');
    }
    return amount.toDouble();
  }

  Map<String, double> _readHoldings(Object? stored) {
    if (stored == null) return {};
    if (stored is! Map) {
      throw const FormatException('Stored wallet holdings are invalid.');
    }

    final holdings = <String, double>{};
    for (final entry in stored.entries) {
      final quantity = entry.value;
      if (entry.key is! String ||
          quantity is! num ||
          !quantity.isFinite ||
          quantity < 0) {
        throw const FormatException('Stored wallet holdings are invalid.');
      }
      if (quantity > 0) holdings[entry.key as String] = quantity.toDouble();
    }
    return holdings;
  }
}

class WalletPortfolio {
  const WalletPortfolio({required this.balance, required this.holdings});

  final double balance;
  final Map<String, double> holdings;
}
