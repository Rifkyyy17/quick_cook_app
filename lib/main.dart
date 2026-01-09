import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'utils/app_constants.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/recipe_viewmodel.dart';
import 'viewmodels/ingredient_viewmodel.dart';
import 'views/welcome_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Setup MultiProvider untuk semua ViewModel
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => RecipeViewModel()),
        ChangeNotifierProvider(create: (_) => IngredientViewModel()),
      ],
      child: MaterialApp(
        title: 'Quick Cook',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppConstants.primaryGreen,
          scaffoldBackgroundColor: AppConstants.backgroundColor,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppConstants.primaryGreen,
          ),
          useMaterial3: true,
        ),
        home: const WelcomeView(),
      ),
    );
  }
}
