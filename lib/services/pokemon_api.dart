import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/pokemon.dart';

class PokemonApi {
  Future<PokemonPage> fetchPage(String url) async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception(
        'Server mengembalikan status ${response.statusCode}.',
      );
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final results = data['results'] as List<dynamic>;

    return PokemonPage(
      pokemons: results
          .map(
            (item) => Pokemon.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      nextUrl: data['next'] as String?,
    );
  }
}