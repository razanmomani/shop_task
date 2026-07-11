import '../repositories/favorites_repository.dart';

class ToggleFavoriteUseCase {
  ToggleFavoriteUseCase(this._repository);

  final FavoritesRepository _repository;

  Future<Set<int>> call(int productId) =>
      _repository.toggleFavorite(productId);
}
