import 'package:sembast/sembast.dart';

class WishlistDataSource {
  final Database database;
  final _store = stringMapStoreFactory.store('wishlist');

  WishlistDataSource({required this.database});

  Future<Set<String>> getFavoriteIds() async =>
      (await _store.findKeys(database)).toSet();

  Future<void> setFavorite(String coinId, {required bool isFavorite}) async {
    final record = _store.record(coinId);
    if (isFavorite) {
      await record.put(database, {'coinId': coinId});
    } else {
      await record.delete(database);
    }
  }
}
