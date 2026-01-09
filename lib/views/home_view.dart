import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_constants.dart';
import '../utils/recipe_image_helper.dart';
import '../viewmodels/recipe_viewmodel.dart';
import 'recipe_detail_view.dart';
import 'favorite_view.dart';
import 'stok_kulkas_view.dart';

/// Home Screen - Main screen dengan search dan recipe list
class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _searchController = TextEditingController();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // Load recipes saat screen pertama kali dibuka
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeViewModel>().loadRecipes();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
    
    if (index == 0) {
      // Already on home
    } else if (index == 1) {
      // Navigate to favorites
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FavoriteView()),
      );
    } else if (index == 2) {
      // Navigate to stok kulkas
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const StokKulkasView()),
      );
    }
  }

  void _handleSearch() {
    final query = _searchController.text.trim();
    context.read<RecipeViewModel>().searchRecipes(query);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header dengan logo
            Container(
              color: AppConstants.primaryGreen,
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.restaurant_menu,
                        color: AppConstants.white,
                        size: 32,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'QUICK COOK',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppConstants.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Masak cepat dari apa yang ada',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppConstants.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onSubmitted: (_) => _handleSearch(),
                      decoration: InputDecoration(
                        hintText: 'Telur, Nasi goreng, Kangkung . . .',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: AppConstants.primaryGreen.withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.defaultPadding,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: AppConstants.primaryGreen,
                      borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                    ),
                    child: IconButton(
                      onPressed: _handleSearch,
                      icon: const Icon(Icons.search, color: AppConstants.white),
                    ),
                  ),
                ],
              ),
            ),
            
            // Photo Search Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
              child: Align(
                alignment: Alignment.centerLeft,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Handle photo search
                  },
                  icon: const Icon(Icons.camera_alt, size: 20),
                  label: const Text('Gunakan foto'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryGreen,
                    foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
                    ),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: AppConstants.defaultPadding),
            
            // Inspirasi Menu Title
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'INSPIRASI MENU',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.primaryGreen,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: AppConstants.defaultPadding),
            
            // Recipe Grid
            Expanded(
              child: Consumer<RecipeViewModel>(
                builder: (context, recipeViewModel, child) {
                  if (recipeViewModel.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppConstants.primaryGreen,
                      ),
                    );
                  }
                  
                  if (recipeViewModel.recipes.isEmpty) {
                    return const Center(
                      child: Text('Tidak ada resep ditemukan'),
                    );
                  }
                  
                  return GridView.builder(
                    padding: const EdgeInsets.all(AppConstants.defaultPadding),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: AppConstants.defaultPadding,
                      mainAxisSpacing: AppConstants.defaultPadding,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: recipeViewModel.recipes.length,
                    itemBuilder: (context, index) {
                      final recipe = recipeViewModel.recipes[index];
                      return _RecipeCard(
                        recipeName: recipe.name,
                        imageUrl: recipe.imageUrl,
                        rating: recipe.rating,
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
                  );
                },
              ),
            ),
          ],
        ),
      ),
      
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTap,
        selectedItemColor: AppConstants.primaryGreen,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble),
            label: 'Cari Resep',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorit',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box),
            label: 'Stok Kulkas',
          ),
        ],
      ),
    );
  }
}

/// Recipe Card Widget
class _RecipeCard extends StatelessWidget {
  final String recipeName;
  final String imageUrl;
  final double rating;
  final VoidCallback onTap;

  const _RecipeCard({
    required this.recipeName,
    required this.imageUrl,
    required this.rating,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppConstants.white,
          borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Real image from network
            Container(
              height: 120,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppConstants.defaultRadius),
                  topRight: Radius.circular(AppConstants.defaultRadius),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppConstants.defaultRadius),
                  topRight: Radius.circular(AppConstants.defaultRadius),
                ),
                child: Image.network(
                  imageUrl,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: RecipeImageHelper.getGradientColors(recipeName),
                        ),
                      ),
                      child: Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                              : null,
                          color: AppConstants.primaryGreen,
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback to gradient placeholder if image fails to load
                    return Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: RecipeImageHelper.getGradientColors(recipeName),
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: CustomPaint(
                              painter: _FoodPatternPainter(),
                            ),
                          ),
                          Positioned(
                            right: 10,
                            bottom: 10,
                            child: Opacity(
                              opacity: 0.3,
                              child: Text(
                                RecipeImageHelper.getBackgroundEmoji(recipeName),
                                style: const TextStyle(fontSize: 50),
                              ),
                            ),
                          ),
                          Center(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                RecipeImageHelper.getIcon(recipeName),
                                size: 40,
                                color: AppConstants.primaryGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(AppConstants.smallPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipeName,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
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
                        rating.toString(),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom Painter untuk membuat pattern food icons
class _FoodPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    // Draw small circles as pattern
    for (double x = 0; x < size.width; x += 30) {
      for (double y = 0; y < size.height; y += 30) {
        canvas.drawCircle(Offset(x, y), 2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
