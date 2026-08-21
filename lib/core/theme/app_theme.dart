import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Palette principale - inspirée de la calligraphie islamique
  static const Color primaryGreen = Color(0xFF1B5E3B);    // Vert profond
  static const Color primaryGold = Color(0xFFD4AF37);     // Or islamique
  static const Color accentTeal = Color(0xFF00897B);      // Sarcelle
  static const Color deepBlue = Color(0xFF1A237E);        // Bleu nuit

  // Surfaces
  static const Color backgroundLight = Color(0xFFF8F6F0); // Parchemin
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceCard = Color(0xFFF3EFE6);     // Crème

  // Dark mode
  static const Color backgroundDark = Color(0xFF0D1B14);  // Vert très sombre
  static const Color surfaceDark = Color(0xFF162620);
  static const Color surfaceCardDark = Color(0xFF1E3328);

  // Texte - AMÉLIORÉ POUR MEILLEUR CONTRASTE
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF5C6B6F);
  static const Color arabicText = Color(0xFF1B3A4B);      // Fond clair
  static const Color arabicTextDark = Color(0xFF1A1A2E);   // Pour fond clair
  static const Color arabicTextLight = Color(0xFFFFFFFF);  // Pour fond sombre
  static const Color arabicGold = Color(0xFFC49B2A);       // Or pour les titres
  static const Color arabicBackground = Color(0xFFF5F0E8); // Fond beige pour versets

  // États
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFE65100);
  static const Color error = Color(0xFFC62828);
}

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryGreen,
          primary: AppColors.primaryGreen,
          secondary: AppColors.primaryGold,
          tertiary: AppColors.accentTeal,
          background: AppColors.backgroundLight,
          surface: AppColors.surfaceLight,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppColors.backgroundLight,
        textTheme: _buildTextTheme(Brightness.light),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primaryGreen,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.surfaceLight,
          selectedItemColor: AppColors.primaryGreen,
          unselectedItemColor: AppColors.textSecondary,
          type: BottomNavigationBarType.fixed,
          elevation: 8,
        ),
        cardTheme: CardThemeData(
          color: AppColors.surfaceCard,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryGreen,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
        ),
      );

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryGreen,
          primary: const Color(0xFF4CAF82),
          secondary: AppColors.primaryGold,
          tertiary: AppColors.accentTeal,
          background: AppColors.backgroundDark,
          surface: AppColors.surfaceDark,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: AppColors.backgroundDark,
        textTheme: _buildTextTheme(Brightness.dark),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.surfaceDark,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.surfaceDark,
          selectedItemColor: Color(0xFF4CAF82),
          unselectedItemColor: Color(0xFF8A9E96),
          type: BottomNavigationBarType.fixed,
        ),
        cardTheme: CardThemeData(
          color: AppColors.surfaceCardDark,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      );

  static TextTheme _buildTextTheme(Brightness brightness) {
    final baseColor = brightness == Brightness.light
        ? AppColors.textPrimary
        : Colors.white;
    final secondaryColor = brightness == Brightness.light
        ? AppColors.textSecondary
        : const Color(0xFF8A9E96);

    return GoogleFonts.nunitoSansTextTheme().copyWith(
      displayLarge: GoogleFonts.nunitoSans(
        fontSize: 32, fontWeight: FontWeight.w700, color: baseColor,
      ),
      displayMedium: GoogleFonts.nunitoSans(
        fontSize: 26, fontWeight: FontWeight.w700, color: baseColor,
      ),
      headlineLarge: GoogleFonts.nunitoSans(
        fontSize: 22, fontWeight: FontWeight.w700, color: baseColor,
      ),
      headlineMedium: GoogleFonts.nunitoSans(
        fontSize: 18, fontWeight: FontWeight.w600, color: baseColor,
      ),
      titleLarge: GoogleFonts.nunitoSans(
        fontSize: 16, fontWeight: FontWeight.w600, color: baseColor,
      ),
      bodyLarge: GoogleFonts.nunitoSans(
        fontSize: 16, fontWeight: FontWeight.w400, color: baseColor,
      ),
      bodyMedium: GoogleFonts.nunitoSans(
        fontSize: 14, fontWeight: FontWeight.w400, color: secondaryColor,
      ),
      labelMedium: GoogleFonts.nunitoSans(
        fontSize: 12, fontWeight: FontWeight.w500, color: secondaryColor,
      ),
    );
  }
}

/// Style de texte arabe - AMÉLIORÉ
class ArabicTextStyle {
  // Style pour les versets - PLUS GRAND ET PLUS LISIBLE
  static TextStyle get verse => const TextStyle(
        fontFamily: 'Amiri',
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: Color(0xFF1A1A2E), // Noir pour meilleur contraste
        height: 2.0,
        letterSpacing: 0.5,
      );

  static TextStyle get regular => const TextStyle(
        fontFamily: 'Amiri',
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.arabicText,
        height: 2.0,
      );

  static TextStyle get large => const TextStyle(
        fontFamily: 'ScheherazadeNew',
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: AppColors.arabicText,
        height: 2.2,
      );

  static TextStyle get small => const TextStyle(
        fontFamily: 'Amiri',
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: AppColors.arabicText,
        height: 1.8,
      );

  // Style pour les titres des sourates
  static TextStyle get surahTitle => const TextStyle(
        fontFamily: 'Amiri',
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: Color(0xFF1A1A2E),
        height: 1.6,
      );

  // Style pour les sourates dans la liste
  static TextStyle get surahList => const TextStyle(
        fontFamily: 'Amiri',
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: Color(0xFF1A1A2E),
        height: 1.6,
      );
}