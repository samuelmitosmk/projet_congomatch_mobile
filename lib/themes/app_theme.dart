// lib/themes/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  // Couleurs de la charte graphique CongoMatch
  static const Color primaryEmerald = Color(0xFF043927); // Vert Émeraude foncé
  static const Color accentGold = Color(0xFFC59B27);    // Doré éclatant
  static const Color surfaceWhite = Color(0xFFFFFFFF); // Blanc pur

  static ThemeData get lightTheme {
    return ThemeData(
      // Fond de base pour les autres pages
      scaffoldBackgroundColor: const Color(0xFFFAF9F6), // Blanc cassé/Crème
      primaryColor: primaryEmerald,
      useMaterial3: true,

      // Configuration des polices
      fontFamily: 'Poppins', // Assurez-vous d'avoir déclaré 'Poppins' dans pubspec.yaml

      textTheme: const TextTheme(
        // Style pour "CongoMatch"
        headlineMedium: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: surfaceWhite, // Utilisé en blanc ici sur fond sombre
          letterSpacing: 0.5,
        ),
        // Style pour le slogan
        bodyLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.normal,
          color: surfaceWhite, // Utilisé en blanc ici sur fond sombre
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}