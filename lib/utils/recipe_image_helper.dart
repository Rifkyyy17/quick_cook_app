import 'package:flutter/material.dart';
import 'app_constants.dart';

/// Helper class untuk mendapatkan icon dan warna placeholder berdasarkan jenis makanan
class RecipeImageHelper {
  /// Get icon berdasarkan nama resep
  static IconData getIcon(String recipeName) {
    final nameLower = recipeName.toLowerCase();
    
    if (nameLower.contains('nasi') || nameLower.contains('goreng')) {
      return Icons.rice_bowl;
    } else if (nameLower.contains('roti') || nameLower.contains('sandwich') || nameLower.contains('burger')) {
      return Icons.bakery_dining;
    } else if (nameLower.contains('telur') || nameLower.contains('omelet')) {
      return Icons.egg;
    } else if (nameLower.contains('tumis') || nameLower.contains('sayur') || nameLower.contains('kangkung')) {
      return Icons.lunch_dining;
    } else if (nameLower.contains('sosis')) {
      return Icons.fastfood;
    } else if (nameLower.contains('kentang')) {
      return Icons.set_meal;
    } else if (nameLower.contains('madu')) {
      return Icons.cake;
    } else {
      return Icons.restaurant_menu;
    }
  }
  
  /// Get gradient colors berdasarkan nama resep
  static List<Color> getGradientColors(String recipeName) {
    final nameLower = recipeName.toLowerCase();
    
    if (nameLower.contains('nasi') || nameLower.contains('goreng')) {
      // Orange/Yellow for rice dishes
      return [
        const Color(0xFFFFA726).withOpacity(0.8),
        const Color(0xFFFF6F00).withOpacity(0.6),
      ];
    } else if (nameLower.contains('roti') || nameLower.contains('sandwich') || nameLower.contains('burger')) {
      // Brown for bread
      return [
        const Color(0xFF8D6E63).withOpacity(0.8),
        const Color(0xFF5D4037).withOpacity(0.6),
      ];
    } else if (nameLower.contains('telur') || nameLower.contains('omelet')) {
      // Yellow for eggs
      return [
        const Color(0xFFFFD54F).withOpacity(0.8),
        const Color(0xFFFFA000).withOpacity(0.6),
      ];
    } else if (nameLower.contains('tumis') || nameLower.contains('sayur') || nameLower.contains('kangkung')) {
      // Green for vegetables
      return [
        const Color(0xFF66BB6A).withOpacity(0.8),
        const Color(0xFF388E3C).withOpacity(0.6),
      ];
    } else if (nameLower.contains('sosis')) {
      // Red for sausages
      return [
        const Color(0xFFEF5350).withOpacity(0.8),
        const Color(0xFFC62828).withOpacity(0.6),
      ];
    } else if (nameLower.contains('kentang')) {
      // Golden for potatoes
      return [
        const Color(0xFFFFB74D).withOpacity(0.8),
        const Color(0xFFF57C00).withOpacity(0.6),
      ];
    } else {
      // Default green
      return [
        AppConstants.primaryGreen.withOpacity(0.7),
        AppConstants.lightGreen.withOpacity(0.5),
      ];
    }
  }
  
  /// Get background emoji/text berdasarkan jenis makanan
  static String getBackgroundEmoji(String recipeName) {
    final nameLower = recipeName.toLowerCase();
    
    if (nameLower.contains('nasi') || nameLower.contains('goreng')) {
      return '🍚';
    } else if (nameLower.contains('roti') || nameLower.contains('sandwich') || nameLower.contains('burger')) {
      return '🍞';
    } else if (nameLower.contains('telur') || nameLower.contains('omelet')) {
      return '🥚';
    } else if (nameLower.contains('tumis') || nameLower.contains('sayur') || nameLower.contains('kangkung')) {
      return '🥬';
    } else if (nameLower.contains('sosis')) {
      return '🌭';
    } else if (nameLower.contains('kentang')) {
      return '🍟';
    } else if (nameLower.contains('madu')) {
      return '🍯';
    } else {
      return '🍽️';
    }
  }
}
