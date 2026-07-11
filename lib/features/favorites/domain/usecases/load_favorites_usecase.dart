import '../repositories/favorites_repository.dart';

class LoadFavoritesUseCase {
  LoadFavoritesUseCase(this._repository);

  final FavoritesRepository _repository;

  Future<Set<int>> call() => _repository.getFavorites();
}
