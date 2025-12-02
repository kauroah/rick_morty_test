import 'character_model.dart';
import 'local_storage_service.dart';
import 'rick_morty_api_service.dart';

class CharactersRepository {
  final RickMortyApiService api;
  final LocalStorageService local;

  CharactersRepository({
    required this.api,
    required this.local,
  });

  Future<List<Character>> loadCachedCharacters() {
    return local.loadCachedCharacters();
  }

  Future<CharactersPage> fetchCharactersPage(int page) async {
    final pageData = await api.fetchCharacters(page: page);
    // We cache all characters progressively – repository caller should pass
    // full list to cache if needed.
    return pageData;
  }

  Future<void> cacheCharacters(List<Character> characters) {
    return local.cacheCharacters(characters);
  }

  Future<Set<int>> loadFavoriteIds() => local.loadFavoriteIds();

  Future<void> saveFavoriteIds(Set<int> ids) => local.saveFavoriteIds(ids);
}
