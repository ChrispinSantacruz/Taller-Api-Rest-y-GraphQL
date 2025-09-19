import 'package:app_graphql/rest/models/pokemon.dart';
import 'package:app_graphql/rest/services/api_service.dart';
import 'package:app_graphql/rest/widgets/error_message.dart';
import 'package:flutter/material.dart';
import 'package:app_graphql/rest/screens/pokemon_detail_screen.dart' as detail;

class PokemonListScreen extends StatefulWidget {
  const PokemonListScreen({super.key});

  @override
  State<PokemonListScreen> createState() => _PokemonListScreenState();
}

class _PokemonListScreenState extends State<PokemonListScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Pokemon>> _pokemonsFuture;

  @override
  void initState() {
    super.initState();
    _loadPokemons();
  }

  void _loadPokemons() {
    setState(() {
      _pokemonsFuture = _apiService.getPokemonList(limit: 10);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokémon List')),
      floatingActionButton: FloatingActionButton(
        onPressed: _loadPokemons,
        tooltip: 'Cargar Pokémons',
        child: const Icon(Icons.refresh),
      ),
      body: FutureBuilder<List<Pokemon>>(
        future: _pokemonsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return ErrorMessage(
              message: 'Failed to load pokemons: ${snapshot.error}',
              onRetry: _loadPokemons,
            );
          } else if (snapshot.hasData) {
            final list = snapshot.data!;
            return ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                final p = list[index];
                return ListTile(
                  leading: p.spriteUrl != null
                      ? Image.network(p.spriteUrl!)
                      : CircleAvatar(child: Text(p.name.substring(0, 1).toUpperCase())),
                  title: Text(p.name),
                  subtitle: Text('Types: ${p.types.join(', ')}'),
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => detail.PokemonDetailScreen(p)));
                  },
                );
              },
            );
          } else {
            return const Center(child: Text('No data available'));
          }
        },
      ),
    );
  }
}
