import '../../../../core/storage/prefs_storage.dart';

class FavoritesLocalDataSource {
  FavoritesLocalDataSource(this._storage);

  final PrefsStorage _storage;
  static const _key = 'favorite_ids';

  Future<Set<int>> getFavorites() async {
    final stored = _storage.getStringList(_key) ?? [];
    return stored.map(int.parse).toSet();
  }

  Future<Set<int>> toggleFavorite(int productId) async {
    final favorites = await getFavorites();
    final updated = Set<int>.from(favorites);
    if (updated.contains(productId)) {
      updated.remove(productId);
    } else {
      updated.add(productId);
    }
    await _storage.setStringList(
      _key,
      updated.map((id) => id.toString()).toList(),
    );
    return updated;
  }
}
