import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_local_datasource.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl(this._local);

  final FavoritesLocalDataSource _local;

  @override
  Future<Set<int>> getFavorites() => _local.getFavorites();

  @override
  Future<Set<int>> toggleFavorite(int productId) =>
      _local.toggleFavorite(productId);
}
