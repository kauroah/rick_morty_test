import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/characters_repository.dart';
import '../../data/character_model.dart';

enum FavoritesSortMode { name, status }

class FavoritesState {
  final Set<int> favoriteIds;
  final FavoritesSortMode sortMode;

  const FavoritesState({
    this.favoriteIds = const {},
    this.sortMode = FavoritesSortMode.name,
  });

  FavoritesState copyWith({
    Set<int>? favoriteIds,
    FavoritesSortMode? sortMode,
  }) {
    return FavoritesState(
      favoriteIds: favoriteIds ?? this.favoriteIds,
      sortMode: sortMode ?? this.sortMode,
    );
  }
}

class FavoritesCubit extends Cubit<FavoritesState> {
  final CharactersRepository repository;

  FavoritesCubit({required this.repository}) : super(const FavoritesState()) {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final ids = await repository.loadFavoriteIds();
    emit(state.copyWith(favoriteIds: ids));
  }

  Future<void> toggleFavorite(int id) async {
    final newIds = Set<int>.from(state.favoriteIds);
    if (newIds.contains(id)) {
      newIds.remove(id);
    } else {
      newIds.add(id);
    }
    await repository.saveFavoriteIds(newIds);
    emit(state.copyWith(favoriteIds: newIds));
  }

  void changeSortMode(FavoritesSortMode mode) {
    emit(state.copyWith(sortMode: mode));
  }

  /// Helper to build sorted favorites list from all characters.
  List<Character> buildSortedFavorites(List<Character> allCharacters) {
    final chars = allCharacters
        .where((c) => state.favoriteIds.contains(c.id))
        .toList();

    switch (state.sortMode) {
      case FavoritesSortMode.name:
        chars.sort((a, b) => a.name.compareTo(b.name));
        break;
      case FavoritesSortMode.status:
        chars.sort((a, b) => a.status.compareTo(b.status));
        break;
    }
    return chars;
  }
}
