import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_graphql/controllers/pokemon_controller.dart';
import 'package:app_graphql/screens/pokemon_detail_screen.dart';

class PokemonListScreen extends StatelessWidget {
  final PokemonController controller = Get.find<PokemonController>();

  PokemonListScreen({super.key}) {
    // Asegurar que el controlador esté registrado globalmente.
    if (!Get.isRegistered<PokemonController>()) Get.put(PokemonController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokémon')),
      body: Obx(() {
        if (controller.isLoading.value) return Center(child: CircularProgressIndicator());
        if (controller.error.value.isNotEmpty) return Center(child: Text('Error: ${controller.error.value}'));
        final list = controller.pokemons;
        return ListView.builder(
          itemCount: list.length,
          itemBuilder: (context, index) {
            final p = list[index];
            return ListTile(
              leading: p.spriteUrl != null ? Image.network(p.spriteUrl!) : CircleAvatar(child: Text(p.name.substring(0,1).toUpperCase())),
              title: Text(p.name),
              subtitle: Text('Types: ${p.types.join(', ')}'),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => PokemonDetailScreen(p))),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.fetchPokemons(),
        child: Icon(Icons.refresh),
      ),
    );
  }
}
