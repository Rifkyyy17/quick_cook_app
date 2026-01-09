import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_constants.dart';
import '../viewmodels/ingredient_viewmodel.dart';
import 'add_ingredient_view.dart';
import 'search_by_ingredients_view.dart';

/// Stok Kulkas Screen - Menampilkan bahan-bahan di kulkas
class StokKulkasView extends StatefulWidget {
  const StokKulkasView({Key? key}) : super(key: key);

  @override
  State<StokKulkasView> createState() => _StokKulkasViewState();
}

class _StokKulkasViewState extends State<StokKulkasView> {
  @override
  void initState() {
    super.initState();
    // Load ingredients
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<IngredientViewModel>().loadIngredients();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppConstants.primaryGreen,
        title: const Text(
          'STOK KULKAS',
          style: TextStyle(
            color: AppConstants.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        iconTheme: const IconThemeData(color: AppConstants.white),
      ),
      body: Consumer<IngredientViewModel>(
        builder: (context, ingredientViewModel, child) {
          if (ingredientViewModel.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppConstants.primaryGreen,
              ),
            );
          }
          
          return Column(
            children: [
              // Table Header
              Container(
                color: AppConstants.primaryGreen,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.defaultPadding,
                  vertical: AppConstants.smallPadding,
                ),
                child: const Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'BAHAN',
                        style: TextStyle(
                          color: AppConstants.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'JUMLAH',
                        style: TextStyle(
                          color: AppConstants.white,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'EXPIRED',
                        style: TextStyle(
                          color: AppConstants.white,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Ingredient List
              Expanded(
                child: ingredientViewModel.ingredients.isEmpty
                    ? const Center(
                        child: Text('Belum ada bahan di kulkas'),
                      )
                    : ListView.builder(
                        itemCount: ingredientViewModel.ingredients.length,
                        itemBuilder: (context, index) {
                          final ingredient = ingredientViewModel.ingredients[index];
                          return Container(
                            decoration: BoxDecoration(
                              color: AppConstants.primaryGreen,
                              border: Border(
                                bottom: BorderSide(
                                  color: AppConstants.white,
                                  width: 1,
                                ),
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.defaultPadding,
                              vertical: AppConstants.defaultPadding,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    ingredient.name,
                                    style: const TextStyle(
                                      color: AppConstants.white,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    '${ingredient.quantity} ${ingredient.unit}',
                                    style: const TextStyle(
                                      color: AppConstants.white,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    ingredient.expiredIn,
                                    style: const TextStyle(
                                      color: AppConstants.white,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
              
              // Add Button
              Padding(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddIngredientView(),
                      ),
                    ).then((_) {
                      // Refresh list after adding
                      context.read<IngredientViewModel>().loadIngredients();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryGreen,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                    ),
                  ),
                  child: const Text(
                    'TAMBAH BAHAN',
                    style: AppConstants.buttonTextStyle,
                  ),
                ),
              ),
              
              // Recommendation Box
              if (ingredientViewModel.recommendation.isNotEmpty)
                Container(
                  margin: const EdgeInsets.fromLTRB(
                    AppConstants.defaultPadding,
                    0,
                    AppConstants.defaultPadding,
                    AppConstants.defaultPadding,
                  ),
                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                  decoration: BoxDecoration(
                    color: AppConstants.primaryGreen,
                    borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.lightbulb,
                        color: Colors.amber,
                        size: 30,
                      ),
                      const SizedBox(width: AppConstants.defaultPadding),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'REKOMENDASI :',
                              style: TextStyle(
                                color: AppConstants.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              ingredientViewModel.recommendation,
                              style: const TextStyle(
                                color: AppConstants.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              
              // View Recipe Button
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppConstants.defaultPadding,
                  0,
                  AppConstants.defaultPadding,
                  AppConstants.largePadding,
                ),
                child: OutlinedButton(
                  onPressed: () {
                    // Navigate to search by ingredients
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SearchByIngredientsView(),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: AppConstants.primaryGreen,
                      width: 2,
                    ),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search,
                        color: AppConstants.primaryGreen,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'CARI RESEP DARI BAHAN INI',
                        style: TextStyle(
                          color: AppConstants.primaryGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
