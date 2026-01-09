/// Model untuk Recipe (Resep Masakan)
class Recipe {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final List<String> ingredients; // Bahan-bahan
  final List<String> steps; // Langkah-langkah
  final bool isFavorite;
  
  Recipe({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.ingredients,
    required this.steps,
    this.isFavorite = false,
  });
  
  // Copy with untuk update property (misal toggle favorite)
  Recipe copyWith({
    String? id,
    String? name,
    String? imageUrl,
    double? rating,
    List<String>? ingredients,
    List<String>? steps,
    bool? isFavorite,
  }) {
    return Recipe(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
  
  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      ingredients: List<String>.from(json['ingredients'] ?? []),
      steps: List<String>.from(json['steps'] ?? []),
      isFavorite: json['isFavorite'] ?? false,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'rating': rating,
      'ingredients': ingredients,
      'steps': steps,
      'isFavorite': isFavorite,
    };
  }
}
