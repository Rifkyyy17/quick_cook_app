/// Model untuk Ingredient - Bahan makanan di stok kulkas
class Ingredient {
  final String id;
  final String name;
  final int quantity;
  final String unit; // Butir, Piring, Botol, Tahun, etc.
  final String expiredIn; // "3-5 Minggu", "1 Hari", "1 Tahun", etc.
  
  Ingredient({
    required this.id,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.expiredIn,
  });
  
  // Copy with untuk update
  Ingredient copyWith({
    String? id,
    String? name,
    int? quantity,
    String? unit,
    String? expiredIn,
  }) {
    return Ingredient(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      expiredIn: expiredIn ?? this.expiredIn,
    );
  }
  
  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? 0,
      unit: json['unit'] ?? '',
      expiredIn: json['expiredIn'] ?? '',
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'unit': unit,
      'expiredIn': expiredIn,
    };
  }
}
