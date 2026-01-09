import '../models/recipe.dart';

/// Recipe Service - handle recipe data
/// Menggunakan dummy data dengan real food images
class RecipeService {
  // Dummy recipe database dengan real food images dari Unsplash
  final List<Recipe> _recipes = [
    Recipe(
      id: '1',
      name: 'Nasi Goreng',
      imageUrl: 'https://images.unsplash.com/photo-1637759079728-3f900db7a782?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTl8fG5hc2klMjBnb3Jlbmd8ZW58MHx8MHx8fDA%3D', // Nasi Goreng
      rating: 4.8,
      ingredients: [
        'Nasi',
        'Telur',
        'Kecap',
        'Cabai',
        'Bawang Merah',
        'Bawang Putih',
      ],
      steps: [
        'Panaskan Wajan. Siapkan wajan anti lengket, lalu tuangkan 1 sendok makan margarin atau minyak goreng ke dalamnya.',
        'Tumis bumbu halus (bawang merah, bawang putih, cabai) hingga harum.',
        'Masukkan Telur, orak-arik hingga matang.',
        'Tambahkan Nasi putih, aduk rata.',
        'Tambahkan Kecap manis dan garam secukupnya.',
        'Aduk hingga bumbu merata, sajikan hangat.',
      ],
    ),
    Recipe(
      id: '2',
      name: 'Tumis Kangkung',
      imageUrl: 'https://images.unsplash.com/photo-1680676066605-08566beed799?q=80&w=800', // Stir fry vegetables
      rating: 4.5,
      ingredients: [
        'Kangkung',
        'Bawang Merah',
        'Bawang Putih',
        'Cabai',
        'Terasi',
      ],
      steps: [
        'Cuci bersih kangkung dan potong-potong',
        'Tumis bawang merah, bawang putih, dan cabai hingga harum',
        'Masukkan terasi, aduk sebentar',
        'Masukkan kangkung dan aduk rata',
        'Tambahkan kecap dan garam secukupnya',
        'Masak hingga kangkung layu tapi tetap renyah',
      ],
    ),
    Recipe(
      id: '3',
      name: 'Burger Homemade',
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800&q=80', // Burger
      rating: 4.6,
      ingredients: [
        'Roti',
        'Daging Sapi',
        'Keju',
        'Telur',
        'Sayuran',
      ],
      steps: [
        'Panggang roti burger hingga kecoklatan',
        'Goreng atau panggang patty daging sapi',
        'Goreng telur mata sapi',
        'Susun roti, letakkan sayuran, tomat',
        'Letakkan patty burger dan keju',
        'Tambahkan telur dan saus',
        'Tutup dengan roti bagian atas',
      ],
    ),
    Recipe(
      id: '4',
      name: 'Roti Bakar Madu',
      imageUrl: 'https://images.unsplash.com/photo-1653194512065-ced623ac3cfc?q=80&w=2072&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // French toast
      rating: 4.7,
      ingredients: [
        'Roti',
        'Madu',
        'Pisang',
        'Mentega',
      ],
      steps: [
        'Olesi roti dengan mentega',
        'Panggang roti hingga kecoklatan di kedua sisi',
        'Olesi dengan madu',
        'Tambahkan potongan pisang di atasnya',
        'Sajikan selagi hangat',
      ],
    ),
    Recipe(
      id: '5',
      name: 'Telur Dadar',
      imageUrl: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=800&q=80', // Omelette
      rating: 4.3,
      ingredients: [
        'Telur',
        'Bawang Merah',
        'Cabai',
        'Garam',
      ],
      steps: [
        'Kocok telur dalam mangkuk',
        'Iris bawang merah dan cabai, masukkan ke telur',
        'Tambahkan garam secukupnya',
        'Panaskan minyak di wajan',
        'Tuang adonan telur, masak hingga matang',
        'Balik sekali agar matang merata',
      ],
    ),
    Recipe(
      id: '6',
      name: 'Nasi Telur Kecap',
      imageUrl: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=800&q=80', // Rice with egg
      rating: 4.6,
      ingredients: [
        'Nasi',
        'Telur',
        'Kecap',
        'Bawang Merah',
      ],
      steps: [
        'Panaskan minyak, tumis bawang merah hingga harum',
        'Masukkan telur, orak-arik',
        'Tambahkan nasi putih',
        'Tuang kecap manis, aduk rata',
        'Masak hingga bumbu meresap',
        'Sajikan hangat',
      ],
    ),
    Recipe(
      id: '7',
      name: 'Omelet Keju',
      imageUrl: 'https://images.unsplash.com/photo-1612929633738-8fe44f7ec841?w=800&q=80', // Cheese omelette
      rating: 4.4,
      ingredients: [
        'Telur',
        'Keju',
        'Susu',
        'Mentega',
      ],
      steps: [
        'Kocok telur dengan susu dan sedikit garam',
        'Panaskan mentega di wajan',
        'Tuang adonan telur',
        'Saat setengah matang, taburi keju parut',
        'Lipat telur menjadi setengah lingkaran',
        'Masak hingga keju meleleh',
      ],
    ),
    Recipe(
      id: '8',
      name: 'Roti Panggang Keju',
      imageUrl: 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=800&q=80', // Grilled cheese sandwich
      rating: 4.5,
      ingredients: [
        'Roti',
        'Keju',
        'Mentega',
      ],
      steps: [
        'Olesi satu sisi roti dengan mentega',
        'Letakkan keju di antara dua lembar roti',
        'Panaskan wajan dengan api kecil',
        'Panggang roti hingga kecoklatan di kedua sisi',
        'Keju akan meleleh di dalamnya',
        'Potong diagonal dan sajikan',
      ],
    ),
    Recipe(
      id: '9',
      name: 'Nasi Putih + Telur Ceplok',
      imageUrl: 'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=800&q=80', // Fried egg with rice
      rating: 4.7,
      ingredients: [
        'Nasi',
        'Telur',
        'Kecap',
      ],
      steps: [
        'Panaskan minyak di wajan',
        'Pecahkan telur, buat telur ceplok/mata sapi',
        'Masak hingga bagian putih matang, kuning setengah matang',
        'Sajikan nasi putih di piring',
        'Letakkan telur ceplok di atasnya',
        'Siram dengan kecap manis',
      ],
    ),
    Recipe(
      id: '10',
      name: 'Tumis Sayuran',
      imageUrl: 'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=800&q=80', // Stir fried vegetables
      rating: 4.4,
      ingredients: [
        'Sayuran',
        'Bawang Putih',
        'Bawang Merah',
        'Cabai',
      ],
      steps: [
        'Cuci dan potong sayuran sesuai selera',
        'Tumis bawang putih dan bawang merah hingga harum',
        'Masukkan cabai, tumis sebentar',
        'Masukkan sayuran, aduk rata',
        'Tambahkan garam dan sedikit air',
        'Masak hingga sayuran matang tapi tetap renyah',
      ],
    ),
    Recipe(
      id: '11',
      name: 'Sandwich Telur',
      imageUrl: 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=800&q=80', // Egg sandwich
      rating: 4.5,
      ingredients: [
        'Roti',
        'Telur',
        'Mentega',
        'Keju',
      ],
      steps: [
        'Kocok telur dengan garam',
        'Buat telur dadar tipis',
        'Panggang roti dengan mentega',
        'Letakkan telur dadar di atas roti',
        'Tambahkan irisan keju',
        'Tutup dengan roti lainnya, potong diagonal',
      ],
    ),
    Recipe(
      id: '12',
      name: 'Sosis Goreng Kecap',
      imageUrl: 'https://images.unsplash.com/photo-1671452443552-3ed5548b71a9?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTl8fHNvc2lzJTIwZ29yZW5nJTIwa2VjYXB8ZW58MHx8MHx8fDA%3D', // Sausages
      rating: 4.3,
      ingredients: [
        'Sosis',
        'Kecap',
        'Bawang Merah',
        'Cabai',
      ],
      steps: [
        'Iris sosis sesuai selera',
        'Goreng sosis hingga kecoklatan',
        'Tumis bawang merah dan cabai',
        'Masukkan sosis goreng',
        'Tambahkan kecap manis',
        'Aduk hingga bumbu merata',
      ],
    ),
    Recipe(
      id: '13',
      name: 'Nasi Goreng Sosis',
      imageUrl: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=800&q=80', // Fried rice with sausage
      rating: 4.8,
      ingredients: [
        'Nasi',
        'Sosis',
        'Telur',
        'Kecap',
        'Bawang Putih',
        'Bawang Merah',
      ],
      steps: [
        'Iris sosis, goreng sebentar',
        'Tumis bawang merah dan bawang putih',
        'Masukkan telur, orak-arik',
        'Tambahkan nasi dan sosis',
        'Tuang kecap manis, aduk rata',
        'Masak hingga bumbu meresap',
      ],
    ),
    Recipe(
      id: '14',
      name: 'Kentang Goreng',
      imageUrl: 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=800&q=80', // French fries
      rating: 4.6,
      ingredients: [
        'Kentang',
        'Garam',
      ],
      steps: [
        'Cuci dan kupas kentang',
        'Potong kentang bentuk stick',
        'Rendam dalam air dingin 15 menit',
        'Tiriskan dan keringkan',
        'Goreng dalam minyak panas hingga kuning keemasan',
        'Tiriskan, taburi garam',
      ],
    ),
    Recipe(
      id: '15',
      name: 'Tumis Kangkung Telur',
      imageUrl: 'https://media.istockphoto.com/id/2241303405/id/foto/piring-panas-kangkung-dengan-telur-puyuh-tampilan-atas-bawah.webp?a=1&b=1&s=612x612&w=0&k=20&c=Bcnoj_EztQIWY8s1geyVoLz_Q-e_XpHShJrOTUIhCfA=', // Kangkung with egg
      rating: 4.7,
      ingredients: [
        'Kangkung',
        'Telur',
        'Bawang Putih',
        'Cabai',
      ],
      steps: [
        'Cuci kangkung, potong-potong',
        'Tumis bawang putih dan cabai',
        'Masukkan telur, orak-arik sebentar',
        'Masukkan kangkung',
        'Tambahkan kecap dan garam',
        'Aduk hingga kangkung layu',
      ],
    ),
  ];
  
  /// Get all recipes
  Future<List<Recipe>> getAllRecipes() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_recipes);
  }
  
  /// Get recipe by ID
  Future<Recipe?> getRecipeById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _recipes.firstWhere((r) => r.id == id);
    } catch (e) {
      return null;
    }
  }
  
  /// Search recipes by name
  Future<List<Recipe>> searchRecipes(String query) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (query.isEmpty) {
      return List.from(_recipes);
    }
    
    return _recipes
        .where((r) => r.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
  
  /// Search recipes by ingredients
  /// Returns recipes that can be made with available ingredients
  /// Sorted by: recipes with most matching ingredients first
  Future<List<RecipeWithMatch>> searchByIngredients(List<String> availableIngredients) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (availableIngredients.isEmpty) {
      return [];
    }
    
    // Normalize available ingredients (lowercase, trim)
    final normalizedAvailable = availableIngredients
        .map((i) => i.toLowerCase().trim())
        .toList();
    
    // Calculate match for each recipe
    List<RecipeWithMatch> recipesWithMatch = [];
    
    for (var recipe in _recipes) {
      int matchCount = 0;
      int totalIngredients = recipe.ingredients.length;
      List<String> matchedIngredients = [];
      List<String> missingIngredients = [];
      
      for (var recipeIngredient in recipe.ingredients) {
        final normalizedRecipeIngredient = recipeIngredient.toLowerCase().trim();
        
        // Check if any available ingredient matches (partial match)
        bool found = normalizedAvailable.any((available) => 
          normalizedRecipeIngredient.contains(available) || 
          available.contains(normalizedRecipeIngredient)
        );
        
        if (found) {
          matchCount++;
          matchedIngredients.add(recipeIngredient);
        } else {
          missingIngredients.add(recipeIngredient);
        }
      }
      
      // Calculate match percentage
      double matchPercentage = (matchCount / totalIngredients) * 100;
      
      // Only include recipes with at least 1 matching ingredient
      if (matchCount > 0) {
        recipesWithMatch.add(RecipeWithMatch(
          recipe: recipe,
          matchCount: matchCount,
          totalIngredients: totalIngredients,
          matchPercentage: matchPercentage,
          matchedIngredients: matchedIngredients,
          missingIngredients: missingIngredients,
        ));
      }
    }
    
    // Sort by match percentage (highest first), then by match count
    recipesWithMatch.sort((a, b) {
      int percentageCompare = b.matchPercentage.compareTo(a.matchPercentage);
      if (percentageCompare != 0) return percentageCompare;
      return b.matchCount.compareTo(a.matchCount);
    });
    
    return recipesWithMatch;
  }
  
  /// Get favorite recipes
  Future<List<Recipe>> getFavoriteRecipes() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _recipes.where((r) => r.isFavorite).toList();
  }
  
  /// Toggle favorite status
  Future<void> toggleFavorite(String recipeId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final index = _recipes.indexWhere((r) => r.id == recipeId);
    if (index != -1) {
      _recipes[index] = _recipes[index].copyWith(
        isFavorite: !_recipes[index].isFavorite,
      );
    }
  }
}

/// Helper class to hold recipe with match information
class RecipeWithMatch {
  final Recipe recipe;
  final int matchCount;
  final int totalIngredients;
  final double matchPercentage;
  final List<String> matchedIngredients;
  final List<String> missingIngredients;
  
  RecipeWithMatch({
    required this.recipe,
    required this.matchCount,
    required this.totalIngredients,
    required this.matchPercentage,
    required this.matchedIngredients,
    required this.missingIngredients,
  });
  
  /// Check if recipe can be made with current ingredients (100% match)
  bool get canBeMade => matchPercentage == 100.0;
  
  /// Check if recipe is almost complete (80% or more)
  bool get isAlmostComplete => matchPercentage >= 80.0;
}

