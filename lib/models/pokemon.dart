class Pokemon {
  const Pokemon({
    required this.name,
    required this.detailUrl,
  });

  final String name;
  final String detailUrl;

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      name: json['name'] as String,
      detailUrl: json['url'] as String,
    );
  }

  String get displayName {
    return name
        .split('-')
        .map(
          (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1)}',
        )
        .join(' ');
  }

  String get idLabel {
    final segments = Uri.parse(detailUrl)
        .pathSegments
        .where((segment) => segment.isNotEmpty)
        .toList();

    final id = segments.isEmpty ? 0 : int.tryParse(segments.last) ?? 0;
    return id.toString().padLeft(3, '0');
  }
}

class PokemonPage {
  const PokemonPage({
    required this.pokemons,
    required this.nextUrl,
  });

  final List<Pokemon> pokemons;
  final String? nextUrl;
}