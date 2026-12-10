class MarketDataException implements Exception {
  final String message;

  const MarketDataException(this.message);

  @override
  String toString() => message;
}
