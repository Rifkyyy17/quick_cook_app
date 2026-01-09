import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_constants.dart';
import '../viewmodels/recipe_viewmodel.dart';
import '../viewmodels/ingredient_viewmodel.dart';
import '../services/recipe_service.dart';
import 'recipe_detail_view.dart';

/// Search by Ingredients Screen - Cari resep berdasarkan bahan yang tersedia
class SearchByIngredientsView extends StatefulWidget {
  const SearchByIngredientsView({Key? key}) : super(key: key);

  @override
  State<SearchByIngredientsView> createState() => _SearchByIngredientsViewState();
}

class _SearchByIngredientsViewState extends State<SearchByIngredientsView> {
  @override
  void initState() {
    super.initState();
    // Load ingredients and search
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchRecipes();
    });
  }

  void _searchRecipes() async {
    final ingredientViewModel = context.read<IngredientViewModel>();
    final recipeViewModel = context.read<RecipeViewModel>();
    
    // Get available ingredients
    await ingredientViewModel.loadIngredients();
    
    // Extract ingredient names
    final ingredientNames = ingredientViewModel.ingredients
        .map((ingredient) => ingredient.name)
        .toList();
    
    // Search recipes by ingredients
    await recipeViewModel.searchRecipesByIngredients(ingredientNames);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppConstants.primaryGreen,
        title: const Text(
          'RESEP DARI BAHAN ANDA',
          style: TextStyle(
            color: AppConstants.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
        iconTheme: const IconThemeData(color: AppConstants.white),
      ),
      body: Consumer2<RecipeViewModel, IngredientViewModel>(
        builder: (context, recipeViewModel, ingredientViewModel, child) {
          if (recipeViewModel.isLoading || ingredientViewModel.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppConstants.primaryGreen,
              ),
            );
          }
          
          // Show available ingredients
          final availableIngredients = ingredientViewModel.ingredients;
          
          if (availableIngredients.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.largePadding),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.kitchen,
                      size: 80,
                      color: AppConstants.textGrey,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Belum ada bahan di kulkas',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tambahkan bahan ke stok kulkas untuk melihat rekomendasi resep',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppConstants.textGrey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppConstants.primaryGreen,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                      ),
                      child: const Text(
                        'Tambah Bahan',
                        style: TextStyle(color: AppConstants.white),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          
          final matchedRecipes = recipeViewModel.recipesByIngredients;
          
          if (matchedRecipes.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.largePadding),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.search_off,
                      size: 80,
                      color: AppConstants.textGrey,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Tidak ada resep ditemukan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Bahan yang tersedia: ${availableIngredients.map((i) => i.name).join(", ")}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppConstants.textGrey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }
          
          return Column(
            children: [
              // Info Card
              Container(
                margin: const EdgeInsets.all(AppConstants.defaultPadding),
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                decoration: BoxDecoration(
                  color: AppConstants.primaryGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                  border: Border.all(
                    color: AppConstants.primaryGreen,
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.info_outline,
                          color: AppConstants.primaryGreen,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Bahan Tersedia (${availableIngredients.length})',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppConstants.primaryGreen,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: availableIngredients.map((ingredient) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppConstants.primaryGreen,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            ingredient.name,
                            style: const TextStyle(
                              color: AppConstants.white,
                              fontSize: 12,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              
              // Results Count
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                child: Text(
                  'Ditemukan ${matchedRecipes.length} resep',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.primaryGreen,
                  ),
                ),
              ),
              
              const SizedBox(height: AppConstants.smallPadding),
              
              // Recipe List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                  itemCount: matchedRecipes.length,
                  itemBuilder: (context, index) {
                    final recipeMatch = matchedRecipes[index];
                    final recipe = recipeMatch.recipe;
                    
                    return _RecipeMatchCard(
                      recipeMatch: recipeMatch,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RecipeDetailView(recipeId: recipe.id),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Recipe Match Card Widget
class _RecipeMatchCard extends StatelessWidget {
  final RecipeWithMatch recipeMatch;
  final VoidCallback onTap;

  const _RecipeMatchCard({
    required this.recipeMatch,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final recipe = recipeMatch.recipe;
    final matchPercentage = recipeMatch.matchPercentage.toInt();
    final canBeMade = recipeMatch.canBeMade;
    final isAlmostComplete = recipeMatch.isAlmostComplete;
    
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.defaultPadding),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Name and Match Badge
              Row(
                children: [
                  Expanded(
                    child: Text(
                      recipe.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppConstants.primaryGreen,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: canBeMade
                          ? Colors.green
                          : isAlmostComplete
                              ? Colors.orange
                              : AppConstants.primaryGreen,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          canBeMade
                              ? Icons.check_circle
                              : isAlmostComplete
                                  ? Icons.warning
                                  : Icons.info,
                          color: AppConstants.white,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$matchPercentage%',
                          style: const TextStyle(
                            color: AppConstants.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
              // Status Message
              Text(
                canBeMade
                    ? '✓ Bisa dibuat! Semua bahan tersedia'
                    : isAlmostComplete
                        ? '⚠ Hampir lengkap, hanya kurang ${recipeMatch.missingIngredients.length} bahan'
                        : 'Cocok ${recipeMatch.matchCount}/${recipeMatch.totalIngredients} bahan',
                style: TextStyle(
                  fontSize: 12,
                  color: canBeMade
                      ? Colors.green
                      : isAlmostComplete
                          ? Colors.orange
                          : AppConstants.textGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              const SizedBox(height: AppConstants.smallPadding),
              
              // Matched Ingredients
              if (recipeMatch.matchedIngredients.isNotEmpty) ...[
                const Text(
                  'Bahan yang Anda punya:',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.primaryGreen,
                  ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: recipeMatch.matchedIngredients.map((ingredient) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green),
                      ),
                      child: Text(
                        ingredient,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.green,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
              
              // Missing Ingredients
              if (recipeMatch.missingIngredients.isNotEmpty) ...[
                const SizedBox(height: AppConstants.smallPadding),
                const Text(
                  'Bahan yang perlu dibeli:',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: recipeMatch.missingIngredients.map((ingredient) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.red.withOpacity(0.3)),
                      ),
                      child: Text(
                        ingredient,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.red.shade700,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
              
              const SizedBox(height: AppConstants.smallPadding),
              
              // Rating
              Row(
                children: [
                  const Icon(
                    Icons.star,
                    size: 16,
                    color: Colors.amber,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    recipe.rating.toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppConstants.primaryGreen,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
