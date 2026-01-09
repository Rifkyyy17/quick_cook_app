import 'package:flutter/foundation.dart';
import '../models/recipe.dart';
import '../services/recipe_service.dart';

/// RecipeViewModel - Handle recipe state dan logic
class RecipeViewModel extends ChangeNotifier {
  final RecipeService _recipeService = RecipeService();
  
  List<Recipe> _recipes = [];
  List<Recipe> _favoriteRecipes = [];
  List<RecipeWithMatch> _recipesByIngredients = [];
  Recipe? _selectedRecipe;
  bool _isLoading = false;
  String? _errorMessage;
  
  // Getters
  List<Recipe> get recipes => _recipes;
  List<Recipe> get favoriteRecipes => _favoriteRecipes;
  List<RecipeWithMatch> get recipesByIngredients => _recipesByIngredients;
  Recipe? get selectedRecipe => _selectedRecipe;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  
  /// Load all recipes
  Future<void> loadRecipes() async {
    _setLoading(true);
    
    try {
      _recipes = await _recipeService.getAllRecipes();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal memuat resep: $e';
    }
    
    _setLoading(false);
  }
  
  /// Load favorite recipes
  Future<void> loadFavoriteRecipes() async {
    _setLoading(true);
    
    try {
      _favoriteRecipes = await _recipeService.getFavoriteRecipes();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal memuat favorit: $e';
    }
    
    _setLoading(false);
  }
  
  /// Search recipes by name
  Future<void> searchRecipes(String query) async {
    _setLoading(true);
    
    try {
      _recipes = await _recipeService.searchRecipes(query);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal mencari resep: $e';
    }
    
    _setLoading(false);
  }
  
  /// Search recipes by ingredients
  /// Takes list of ingredient names from stok kulkas
  Future<void> searchRecipesByIngredients(List<String> ingredients) async {
    _setLoading(true);
    
    try {
      _recipesByIngredients = await _recipeService.searchByIngredients(ingredients);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal mencari resep berdasarkan bahan: $e';
    }
    
    _setLoading(false);
  }
  
  /// Select a recipe for detail view
  Future<void> selectRecipe(String recipeId) async {
    _setLoading(true);
    
    try {
      _selectedRecipe = await _recipeService.getRecipeById(recipeId);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal memuat detail resep: $e';
    }
    
    _setLoading(false);
  }
  
  /// Toggle favorite status
  Future<void> toggleFavorite(String recipeId) async {
    try {
      await _recipeService.toggleFavorite(recipeId);
      
      // Update local list
      await loadRecipes();
      await loadFavoriteRecipes();
      
      // Update selected recipe if it's the same
      if (_selectedRecipe?.id == recipeId) {
        await selectRecipe(recipeId);
      }
      
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal update favorit: $e';
    }
    
    notifyListeners();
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
  
  /// Clear ingredient search results
  void clearIngredientSearch() {
    _recipesByIngredients = [];
    notifyListeners();
  }
}

