import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_constants.dart';
import '../viewmodels/ingredient_viewmodel.dart';

/// Add Ingredient Screen - Form untuk tambah bahan
class AddIngredientView extends StatefulWidget {
  const AddIngredientView({Key? key}) : super(key: key);

  @override
  State<AddIngredientView> createState() => _AddIngredientViewState();
}

class _AddIngredientViewState extends State<AddIngredientView> {
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _unitController = TextEditingController();
  final _expiredController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _unitController.dispose();
    _expiredController.dispose();
    super.dispose();
  }

  void _handleAddIngredient() async {
    // Validation
    if (_nameController.text.trim().isEmpty ||
        _quantityController.text.trim().isEmpty ||
        _unitController.text.trim().isEmpty ||
        _expiredController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mohon lengkapi semua field'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final quantity = int.tryParse(_quantityController.text.trim());
    if (quantity == null || quantity <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Jumlah harus berupa angka positif'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final ingredientViewModel = context.read<IngredientViewModel>();
    
    final success = await ingredientViewModel.addIngredient(
      name: _nameController.text.trim(),
      quantity: quantity,
      unit: _unitController.text.trim(),
      expiredIn: _expiredController.text.trim(),
    );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Bahan berhasil ditambahkan'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(ingredientViewModel.errorMessage ?? 'Gagal menambahkan bahan'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppConstants.primaryGreen,
        title: const Text(
          'TAMBAHKAN BAHAN',
          style: TextStyle(
            color: AppConstants.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        iconTheme: const IconThemeData(color: AppConstants.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            children: [
              const SizedBox(height: AppConstants.defaultPadding),
              
              // Form Container
              Container(
                padding: const EdgeInsets.all(AppConstants.largePadding),
                decoration: BoxDecoration(
                  color: AppConstants.primaryGreen,
                  borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Bahan Field
                    const Text(
                      'BAHAN',
                      style: TextStyle(
                        color: AppConstants.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppConstants.smallPadding),
                    TextField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        hintText: 'Masukan nama bahan',
                        filled: true,
                        fillColor: AppConstants.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.all(AppConstants.defaultPadding),
                      ),
                    ),
                    
                    const SizedBox(height: AppConstants.defaultPadding),
                    
                    // Jumlah Field
                    const Text(
                      'JUMLAH',
                      style: TextStyle(
                        color: AppConstants.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppConstants.smallPadding),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: TextField(
                            controller: _quantityController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: 'Masukan jumlah bahan',
                              filled: true,
                              fillColor: AppConstants.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: const EdgeInsets.all(AppConstants.defaultPadding),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppConstants.smallPadding),
                        Expanded(
                          child: TextField(
                            controller: _unitController,
                            decoration: InputDecoration(
                              hintText: 'Unit',
                              filled: true,
                              fillColor: AppConstants.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: const EdgeInsets.all(AppConstants.defaultPadding),
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: AppConstants.defaultPadding),
                    
                    // Expired Field
                    const Text(
                      'EXPIRED',
                      style: TextStyle(
                        color: AppConstants.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppConstants.smallPadding),
                    TextField(
                      controller: _expiredController,
                      decoration: InputDecoration(
                        hintText: 'Tentukan berapa lama bahan bertahan',
                        filled: true,
                        fillColor: AppConstants.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.all(AppConstants.defaultPadding),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppConstants.largePadding),
              
              // Buttons Row
              Row(
                children: [
                  // Back Button
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: AppConstants.primaryGreen,
                          width: 2,
                        ),
                        minimumSize: const Size(0, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: AppConstants.primaryGreen,
                      ),
                    ),
                  ),
                  
                  const SizedBox(width: AppConstants.defaultPadding),
                  
                  // Add Button
                  Expanded(
                    flex: 3,
                    child: Consumer<IngredientViewModel>(
                      builder: (context, ingredientViewModel, child) {
                        return ElevatedButton(
                          onPressed: ingredientViewModel.isLoading ? null : _handleAddIngredient,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppConstants.primaryGreen,
                            minimumSize: const Size(0, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                            ),
                          ),
                          child: ingredientViewModel.isLoading
                              ? const CircularProgressIndicator(color: AppConstants.white)
                              : const Text(
                                  'TAMBAH BAHAN',
                                  style: AppConstants.buttonTextStyle,
                                ),
                        );
                      },
                    ),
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
