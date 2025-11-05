class PokemonCard {
  final String id;
  final String image;
  final String localId;
  final String name;
  // final String category;
  // final String description;
  // final String rarity;

  bool isChecked = false;

  PokemonCard({
    required this.id,
    required this.image,
    required this.localId,
    required this.name,
    // required this.category,
    // required this.description,
    // this.rarity = "",
  });

  String get imageLow => '$image/low.png';
  String get imageHigh => '$image/high.png';

  void toggleIsChecked() {
    isChecked = !isChecked;
  }

  factory PokemonCard.fromJson(Map<String, dynamic> json) {
    return PokemonCard(
      id: json['id'] as String,
      image: json['image'] as String,
      localId: json['localId'] as String,
      name: json['name'] as String,
      // category: json['category'] as String,
      // description: json['description'] as String,
      // rarity: json['rarity'],
    );
  }
}
