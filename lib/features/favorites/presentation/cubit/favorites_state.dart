class FavoritesState {
  const FavoritesState({this.ids = const {}});

  final Set<int> ids;

  FavoritesState copyWith({Set<int>? ids}) {
    return FavoritesState(ids: ids ?? this.ids);
  }
}
