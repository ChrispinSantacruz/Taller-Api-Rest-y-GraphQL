import 'dart:convert';

import 'package:app_graphql/rest/models/user.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String base = 'https://pokeapi.co/api/v2';

  /// Obtiene la lista de pokémon (nombre y url) con limit
  Future<List<Pokemon>> getPokemonList({int limit = 10}) async {
    try {
      final uri = Uri.parse('$base/pokemon?limit=$limit');
      final resp = await http.get(uri);
      if (resp.statusCode != 200) throw Exception('Failed to load pokemon list');
      final Map<String, dynamic> body = json.decode(resp.body);
      final List<dynamic> results = body['results'] ?? [];
      // Por cada entry, pedimos detalle para construir Pokemon completo
      final List<Pokemon> pokemons = [];
      for (final item in results) {
        final name = item['name'] as String?;
        if (name != null) {
          final p = await getPokemonByName(name);
          if (p != null) pokemons.add(p);
        }
      }
      return pokemons;
    } catch (e) {
      throw Exception('Error fetching pokemon list: $e');
    }
  }

  Future<Pokemon?> getPokemonByName(String name) async {
    try {
      final uri = Uri.parse('$base/pokemon/$name');
      final resp = await http.get(uri);
      if (resp.statusCode != 200) return null;
      final Map<String, dynamic> body = json.decode(resp.body);
      return Pokemon.fromJson(body);
    } catch (e) {
      throw Exception('Error fetching pokemon $name: $e');
    }
  }
}
