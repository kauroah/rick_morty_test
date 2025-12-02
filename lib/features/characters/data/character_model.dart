import 'dart:convert';

class Character {
  final int id;
  final String name;
  final String status;
  final String species;
  final String image;
  final String originName;
  final String locationName;

  const Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.image,
    required this.originName,
    required this.locationName,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] as int,
      name: json['name'] as String,
      status: json['status'] as String? ?? '',
      species: json['species'] as String? ?? '',
      image: json['image'] as String? ?? '',
      originName: (json['origin']?['name'] ?? '') as String,
      locationName: (json['location']?['name'] ?? '') as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'status': status,
        'species': species,
        'image': image,
        'originName': originName,
        'locationName': locationName,
      };

  static List<Character> listFromJson(String jsonStr) {
    final decoded = json.decode(jsonStr) as List<dynamic>;
    return decoded
        .map((e) => Character.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static String listToJson(List<Character> characters) {
    final list = characters.map((c) => c.toJson()).toList();
    return json.encode(list);
  }
}
