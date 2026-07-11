abstract class FavoritesRepository {
  Future<Set<int>> getFavorites();
  Future<Set<int>> toggleFavorite(int productId);
}
