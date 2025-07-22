import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF6366F1); // Indigo-500
  static const Color primaryLight = Color(0xFF8B5CF6); // Purple-500
  static const Color primaryDark = Color(0xFF4F46E5); // Indigo-600
  
  static const Color secondary = Color(0xFF10B981); // Emerald-500
  static const Color secondaryLight = Color(0xFF34D399); // Emerald-400
  
  static const Color background = Color(0xFFFAFAFA); // Gray-50
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF3F4F6); // Gray-100
  
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onBackground = Color(0xFF1F2937); // Gray-800
  static const Color onSurface = Color(0xFF1F2937); // Gray-800
  static const Color onSurfaceVariant = Color(0xFF6B7280); // Gray-500
  
  static const Color error = Color(0xFFEF4444); // Red-500
  static const Color onError = Color(0xFFFFFFFF);
  
  static const Color warning = Color(0xFFF59E0B); // Amber-500
  static const Color success = Color(0xFF10B981); // Emerald-500
  static const Color info = Color(0xFF3B82F6); // Blue-500
  

  // Text Colors



  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
