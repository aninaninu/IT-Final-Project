import 'package:flutter/material.dart';

class AppColors {
  // Core Summer Quest poster palette
  static const Color cream = Color(0xFFFFF8E7);        // Light warm sand background
  static const Color white = Color(0xFFFFFFFF);
  static const Color darkGreen = Color(0xFF2E5A27);    // Palm tree dark green
  static const Color skyBlue = Color(0xFF8ECAE6);      // Poster sky blue
  static const Color oceanBlue = Color(0xFF219EBC);    // Deep ocean accent
  static const Color sand = Color(0xFFF3D59B);         // Beach sand
  static const Color maroon = Color(0xFF5A1818);       // Title outline / shadow
  static const Color sunYellow = Color(0xFFFFD166);    // Bright sun yellow
  static const Color sunsetOrange = Color(0xFFFF8C42); // Top of title gradient
  static const Color sunsetPink = Color(0xFFEF476F);   // Bottom of title gradient

  static const List<Color> sunsetGradient = [
    sunsetOrange,
    sunsetPink,
  ];

  // Compatibility with existing screens
  static const Color gray = Color(0xFF808080);
  static const Color grey = Color(0xFF808080);
  static const Color sageGreen = Color(0xFF84A98C);
  static const Color gold = Color(0xFFFFD166);
}
