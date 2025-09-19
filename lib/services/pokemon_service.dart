import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:app_graphql/models/pokemon.dart';

class PokemonService {
  static const String base = 'https://pokeapi.co/api/v2';

  Future<List<Pokemon>> getPokemonList({int limit = 10}) async {
    final uri = Uri.parse('$base/pokemon?limit=$limit');
    final resp = await http.get(uri);
    if (resp.statusCode != 200) throw Exception('Failed to load pokemon list');
    final Map<String, dynamic> body = json.decode(resp.body);
    final List<dynamic> results = body['results'] ?? [];

    final futures = results.map<Future<Pokemon?>>((item) async {
      final name = item['name'] as String?;
      if (name == null) return null;
      return getPokemonByName(name);
    });

    final resolved = await Future.wait(futures);
    return resolved.whereType<Pokemon>().toList();
  }

  Future<Pokemon?> getPokemonByName(String name) async {
    final uri = Uri.parse('$base/pokemon/$name');
    final resp = await http.get(uri);
    if (resp.statusCode != 200) return null;
    final Map<String, dynamic> body = json.decode(resp.body);
    return Pokemon.fromJson(body);
  }
}
