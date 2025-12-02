import 'package:shared_preferences/shared_preferences.dart';
import 'character_model.dart';

class LocalStorageService {
  static const _charactersKey = 'cached_characters';
  static const _favoritesKey = 'favorite_ids';
  static const _isDarkThemeKey = 'is_dark_theme';

  Future<void> cacheCharacters(List<Character> characters) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _charactersKey,
      Character.listToJson(characters),
    );
  }

  Future<List<Character>> loadCachedCharacters() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_charactersKey);
    if (jsonStr == null) return [];
    return Character.listFromJson(jsonStr);
  }

  Future<void> saveFavoriteIds(Set<int> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _favoritesKey,
      ids.map((e) => e.toString()).toList(),
    );
  }

  Future<Set<int>> loadFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favoritesKey);
    if (list == null) return {};
    return list.map(int.parse).toSet();
  }

  Future<void> saveIsDarkTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isDarkThemeKey, value);
  }

  Future<bool> loadIsDarkTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isDarkThemeKey) ?? false;
  }
}
