import 'package:flutter/material.dart';

/// App Constants - Colors, Text Styles, and UI Constants
class AppConstants {
  // Primary color - Green theme dari design
  static const Color primaryGreen = Color(0xFF2D5F4F);
  static const Color lightGreen = Color(0xFF4A9B7F);
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color textGrey = Color(0xFF757575);
  
  // Text Styles
  static const TextStyle headingStyle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: white,
  );
  
  static const TextStyle titleStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: primaryGreen,
  );
  
  static const TextStyle bodyStyle = TextStyle(
    fontSize: 14,
    color: black,
  );
  
  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: white,
  );
  
  // Padding & Spacing
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  
  // Border Radius
  static const double defaultRadius = 12.0;
  static const double buttonRadius = 25.0;
}
