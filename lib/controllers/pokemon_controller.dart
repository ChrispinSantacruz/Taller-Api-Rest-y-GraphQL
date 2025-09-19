import 'package:get/get.dart';
import 'package:app_graphql/models/pokemon.dart';
import 'package:app_graphql/services/pokemon_service.dart';

class PokemonController extends GetxController {
  final PokemonService _service = PokemonService();

  final RxList<Pokemon> pokemons = <Pokemon>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPokemons();
  }

  Future<void> fetchPokemons({int limit = 10}) async {
    isLoading.value = true;
    error.value = '';
    try {
      final list = await _service.getPokemonList(limit: limit);
      pokemons.value = list;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      error.value = e.toString();
    }
  }
}
