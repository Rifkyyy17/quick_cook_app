import '../models/ingredient.dart';

/// Ingredient Service - handle stok kulkas
/// Menggunakan dummy data
class IngredientService {
  // Dummy ingredient database
  final List<Ingredient> _ingredients = [
    Ingredient(
      id: '1',
      name: 'Telur',
      quantity: 3,
      unit: 'Butir',
      expiredIn: '3-5 Minggu',
    ),
    Ingredient(
      id: '2',
      name: 'Nasi',
      quantity: 1,
      unit: 'Piring',
      expiredIn: '1 Hari',
    ),
    Ingredient(
      id: '3',
      name: 'Kecap',
      quantity: 1,
      unit: 'Botol',
      expiredIn: '1 tahun',
    ),
    Ingredient(
      id: '4',
      name: 'Roti',
      quantity: 1,
      unit: 'Bungkus',
      expiredIn: '1 Minggu',
    ),
    Ingredient(
      id: '5',
      name: 'Sosis',
      quantity: 3,
      unit: 'Bungkus',
      expiredIn: '1 Bulan',
    ),
  ];
  
  /// Get all ingredients
  Future<List<Ingredient>> getAllIngredients() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_ingredients);
  }
  
  /// Add new ingredient
  Future<void> addIngredient(Ingredient ingredient) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _ingredients.add(ingredient);
  }
  
  /// Update ingredient
  Future<void> updateIngredient(Ingredient ingredient) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final index = _ingredients.indexWhere((i) => i.id == ingredient.id);
    if (index != -1) {
      _ingredients[index] = ingredient;
    }
  }
  
  /// Delete ingredient
  Future<void> deleteIngredient(String ingredientId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _ingredients.removeWhere((i) => i.id == ingredientId);
  }
  
  /// Get ingredient by ID
  Future<Ingredient?> getIngredientById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _ingredients.firstWhere((i) => i.id == id);
    } catch (e) {
      return null;
    }
  }
  
  /// Generate recommendation based on expiry
  String getRecommendation() {
    // Logika sederhana: cari bahan yang akan expired
    for (var ingredient in _ingredients) {
      if (ingredient.expiredIn.toLowerCase().contains('hari')) {
        return 'Masak ${ingredient.name} sebelum expired !!';
      }
    }
    return 'Semua bahan masih segar!';
  }
}
