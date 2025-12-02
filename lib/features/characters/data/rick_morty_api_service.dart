import 'dart:convert';
import 'package:http/http.dart' as http;
import 'character_model.dart';

class RickMortyApiService {
  static const _baseUrl = 'https://rickandmortyapi.com/api';

  Future<CharactersPage> fetchCharacters({int page = 1}) async {
    final uri = Uri.parse('$_baseUrl/character?page=$page');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load characters (code ${response.statusCode})');
    }

    final body = json.decode(response.body) as Map<String, dynamic>;
    final results = body['results'] as List<dynamic>;
    final characters = results
        .map((e) => Character.fromJson(e as Map<String, dynamic>))
        .toList();

    final info = body['info'] as Map<String, dynamic>;
    final next = info['next'] as String?;
    final hasMore = next != null;

    return CharactersPage(characters: characters, hasMore: hasMore);
  }
}

class CharactersPage {
  final List<Character> characters;
  final bool hasMore;

  CharactersPage({required this.characters, required this.hasMore});
}
