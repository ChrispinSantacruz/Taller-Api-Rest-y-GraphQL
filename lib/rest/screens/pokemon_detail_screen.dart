import 'package:app_graphql/rest/models/pokemon.dart';
import 'package:flutter/material.dart';

class PokemonDetailScreen extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonDetailScreen(this.pokemon, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pokemon.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (pokemon.spriteUrl != null)
              Center(child: Image.network(pokemon.spriteUrl!)),
            const SizedBox(height: 16.0),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow('ID', '${pokemon.id}'),
                    Divider(),
                    _buildInfoRow('Name', pokemon.name),
                    Divider(),
                    _buildInfoRow('Height', '${pokemon.height}'),
                    Divider(),
                    _buildInfoRow('Weight', '${pokemon.weight}'),
                    Divider(),
                    _buildInfoRow('Types', pokemon.types.join(', ')),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(label, style: TextStyle(color: Colors.grey))),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
