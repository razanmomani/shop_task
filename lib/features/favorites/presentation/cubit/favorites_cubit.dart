import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/load_favorites_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._loadFavorites, this._toggleFavorite)
      : super(const FavoritesState());

  final LoadFavoritesUseCase _loadFavorites;
  final ToggleFavoriteUseCase _toggleFavorite;

  Future<void> load() async {
    final ids = await _loadFavorites();
    emit(state.copyWith(ids: ids));
  }

  Future<void> toggle(int productId) async {
    final ids = await _toggleFavorite(productId);
    emit(state.copyWith(ids: ids));
  }
}
