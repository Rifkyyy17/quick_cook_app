import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_constants.dart';
import '../viewmodels/recipe_viewmodel.dart';
import 'recipe_detail_view.dart';

/// Favorite Screen - Menampilkan resep favorit
class FavoriteView extends StatefulWidget {
  const FavoriteView({Key? key}) : super(key: key);

  @override
  State<FavoriteView> createState() => _FavoriteViewState();
}

class _FavoriteViewState extends State<FavoriteView> {
  @override
  void initState() {
    super.initState();
    // Load favorite recipes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeViewModel>().loadFavoriteRecipes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppConstants.primaryGreen,
        title: const Text(
          'FAVORIT',
          style: TextStyle(
            color: AppConstants.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        iconTheme: const IconThemeData(color: AppConstants.white),
      ),
      body: Consumer<RecipeViewModel>(
        builder: (context, recipeViewModel, child) {
          if (recipeViewModel.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppConstants.primaryGreen,
              ),
            );
          }
          
          if (recipeViewModel.favoriteRecipes.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: AppConstants.textGrey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Belum ada resep favorit',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppConstants.textGrey,
                    ),
                  ),
                ],
              ),
            );
          }
          
          return ListView.builder(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            itemCount: recipeViewModel.favoriteRecipes.length,
            itemBuilder: (context, index) {
              final recipe = recipeViewModel.favoriteRecipes[index];
              return Card(
                margin: const EdgeInsets.only(bottom: AppConstants.defaultPadding),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(AppConstants.defaultPadding),
                  leading: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppConstants.primaryGreen.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                    ),
                    child: const Icon(
                      Icons.restaurant,
                      color: AppConstants.primaryGreen,
                      size: 40,
                    ),
                  ),
                  title: Text(
                    recipe.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppConstants.primaryGreen,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        recipe.ingredients.take(3).join(', '),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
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
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      // Toggle favorite (remove)
                      context.read<RecipeViewModel>().toggleFavorite(recipe.id);
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RecipeDetailView(recipeId: recipe.id),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
