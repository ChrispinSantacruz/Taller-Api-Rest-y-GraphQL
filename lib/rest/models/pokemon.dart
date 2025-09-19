class Pokemon {
  final int id;
  final String name;
  final int height;
  final int weight;
  final List<String> types;
  final String? spriteUrl;

  Pokemon({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.types,
    this.spriteUrl,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    final typesList = <String>[];
    if (json['types'] != null) {
      for (final t in (json['types'] as List<dynamic>)) {
        final typeName = t['type'] != null ? t['type']['name'] as String? : null;
        if (typeName != null) typesList.add(typeName);
      }
    }

    final sprite = (json['sprites'] != null) ? (json['sprites']['front_default'] as String?) : null;

    return Pokemon(
      id: json['id'] as int,
      name: json['name'] as String,
      height: json['height'] as int,
      weight: json['weight'] as int,
      types: typesList,
      spriteUrl: sprite,
    );
  }
}
