import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_constants.dart';
import '../viewmodels/recipe_viewmodel.dart';

/// Recipe Detail Screen - Menampilkan detail resep lengkap
class RecipeDetailView extends StatefulWidget {
  final String recipeId;
  
  const RecipeDetailView({
    Key? key,
    required this.recipeId,
  }) : super(key: key);

  @override
  State<RecipeDetailView> createState() => _RecipeDetailViewState();
}

class _RecipeDetailViewState extends State<RecipeDetailView> {
  @override
  void initState() {
    super.initState();
    // Load recipe detail
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeViewModel>().selectRecipe(widget.recipeId);
    });
  }

  void _toggleFavorite() {
    context.read<RecipeViewModel>().toggleFavorite(widget.recipeId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      body: Consumer<RecipeViewModel>(
        builder: (context, recipeViewModel, child) {
          if (recipeViewModel.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppConstants.primaryGreen,
              ),
            );
          }
          
          final recipe = recipeViewModel.selectedRecipe;
          
          if (recipe == null) {
            return const Center(
              child: Text('Resep tidak ditemukan'),
            );
          }
          
          return CustomScrollView(
            slivers: [
              // App Bar dengan image
              SliverAppBar(
                expandedHeight: 250,
                pinned: true,
                backgroundColor: AppConstants.primaryGreen,
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.network(
                    recipe.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: AppConstants.primaryGreen.withOpacity(0.3),
                        child: Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                            color: AppConstants.white,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppConstants.primaryGreen.withOpacity(0.3),
                        child: const Center(
                          child: Icon(
                            Icons.restaurant,
                            size: 100,
                            color: AppConstants.primaryGreen,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              
              // Content
              SliverToBoxAdapter(
                child: Column(
                  children: [
                  Container(
                    color: AppConstants.white,
                    padding: const EdgeInsets.all(AppConstants.defaultPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Recipe Name & Rating
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                recipe.name.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 24,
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
                                color: AppConstants.primaryGreen,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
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
                                      color: AppConstants.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              onPressed: _toggleFavorite,
                              icon: Icon(
                                recipe.isFavorite ? Icons.favorite : Icons.favorite_border,
                                color: recipe.isFavorite ? Colors.red : AppConstants.primaryGreen,
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: AppConstants.largePadding),
                        
                        // Bahan Section
                        Container(
                          padding: const EdgeInsets.all(AppConstants.defaultPadding),
                          decoration: BoxDecoration(
                            color: AppConstants.primaryGreen,
                            borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Bahan :',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppConstants.white,
                                ),
                              ),
                              const SizedBox(height: AppConstants.smallPadding),
                              ...recipe.ingredients.map((ingredient) => Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.check,
                                      size: 16,
                                      color: AppConstants.white,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      ingredient,
                                      style: const TextStyle(
                                        color: AppConstants.white,
                                      ),
                                    ),
                                  ],
                                ),
                              )).toList(),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: AppConstants.largePadding),
                        
                        // Langkah Section
                        const Text(
                          'Langkah :',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppConstants.primaryGreen,
                          ),
                        ),
                        const SizedBox(height: AppConstants.smallPadding),
                        
                        ...recipe.steps.asMap().entries.map((entry) {
                          int idx = entry.key;
                          String step = entry.value;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: AppConstants.smallPadding),
                            child: Container(
                              padding: const EdgeInsets.all(AppConstants.defaultPadding),
                              decoration: BoxDecoration(
                                color: AppConstants.primaryGreen.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: const BoxDecoration(
                                      color: AppConstants.primaryGreen,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '${idx + 1}',
                                        style: const TextStyle(
                                          color: AppConstants.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: AppConstants.defaultPadding),
                                  Expanded(
                                    child: Text(
                                      step,
                                      style: const TextStyle(
                                        color: AppConstants.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                        
                        const SizedBox(height: AppConstants.largePadding),
                      ],
                    ),
                  ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
