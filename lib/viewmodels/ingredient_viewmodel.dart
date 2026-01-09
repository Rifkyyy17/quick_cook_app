import 'package:flutter/foundation.dart';
import '../models/ingredient.dart';
import '../services/ingredient_service.dart';

/// IngredientViewModel - Handle ingredient/stok kulkas state dan logic
class IngredientViewModel extends ChangeNotifier {
  final IngredientService _ingredientService = IngredientService();
  
  List<Ingredient> _ingredients = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _recommendation = '';
  
  // Getters
  List<Ingredient> get ingredients => _ingredients;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get recommendation => _recommendation;
  
  /// Load all ingredients
  Future<void> loadIngredients() async {
    _setLoading(true);
    
    try {
      _ingredients = await _ingredientService.getAllIngredients();
      _recommendation = _ingredientService.getRecommendation();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal memuat stok kulkas: $e';
    }
    
    _setLoading(false);
  }
  
  /// Add new ingredient
  Future<bool> addIngredient({
    required String name,
    required int quantity,
    required String unit,
    required String expiredIn,
  }) async {
    _setLoading(true);
    
    try {
      final newIngredient = Ingredient(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        quantity: quantity,
        unit: unit,
        expiredIn: expiredIn,
      );
      
      await _ingredientService.addIngredient(newIngredient);
      await loadIngredients(); // Reload to update list
      _errorMessage = null;
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menambahkan bahan: $e';
      _setLoading(false);
      return false;
    }
  }
  
  /// Update existing ingredient
  Future<bool> updateIngredient(Ingredient ingredient) async {
    _setLoading(true);
    
    try {
      await _ingredientService.updateIngredient(ingredient);
      await loadIngredients();
      _errorMessage = null;
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = 'Gagal update bahan: $e';
      _setLoading(false);
      return false;
    }
  }
  
  /// Delete ingredient
  Future<bool> deleteIngredient(String ingredientId) async {
    _setLoading(true);
    
    try {
      await _ingredientService.deleteIngredient(ingredientId);
      await loadIngredients();
      _errorMessage = null;
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = 'Gagal hapus bahan: $e';
      _setLoading(false);
      return false;
    }
  }
  
  /// Helper method untuk set loading state
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
  
  /// Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
