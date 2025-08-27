import 'package:flutter/material.dart';

class AppColors {
  // Colores principales
  static const Color primaryDark = Color(0xFF293E40);    // Outer Space
  static const Color primaryLight = Color(0xFF80B6A1);  // Green Sheen
  static const Color accentGreen = Color(0xFF008000);   // Verde Clásico
  
  // Colores neutros
  static const Color neutralLight = Color(0xFFFFFFFF);  // Blanco
  static const Color neutralGray = Color(0xFFE5E5E5);  // Gris Claro
  
  // Variaciones y transparencias
  static const Color primaryDarkTransparent = Color(0x80293E40);
  static const Color primaryLightTransparent = Color(0x8080B6A1);
  static const Color accentGreenTransparent = Color(0x80008000);
  
  // Colores de estado
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);
  
  // Gradientes
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryDark, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    colors: [accentGreen, primaryLight],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
