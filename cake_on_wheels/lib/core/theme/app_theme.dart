import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Forest Green & Neon Emerald Palette + Website Berry & Caramel Gold Integration
  static const Color bgDark = Color(0xFF0A1D13);           // Deep Forest Green
  static const Color bgCardDark = Color(0xFF132E20);       // Dark Forest Card
  static const Color bgCardBorderDark = Color(0xFF1F4732); // Forest Border

  static const Color primaryEmerald = Color(0xFF00E676);   // Vibrant Neon Emerald Green
  static const Color primaryEmeraldHover = Color(0xFF00C853);
  static const Color primaryEmeraldGlow = Color(0x5500E676);

  // Website Brand Colors
  static const Color primaryBerry = Color(0xFFE61C5C);    // Signature Berry Pink
  static const Color secondaryGold = Color(0xFFF5A623);   // Signature Caramel Gold

  static const Color secondaryAccent = Color(0xFFFFD600);  // Gold Accent
  static const Color bannerGreen = Color(0xFF0F3622);     // Category Curved Banner Green

  static const Color textLight = Color(0xFFFFFFFF);
  static const Color textMutedLight = Color(0xFFA3C9B4);   // Soft Sage Text

  static const Color bgLight = Color(0xFFF2F9F5);
  static const Color bgCardLight = Color(0xFFFFFFFF);
  static const Color bgCardBorderLight = Color(0xFFD0E6DA);
  static const Color textDark = Color(0xFF0E2E1D);
  static const Color textMutedDark = Color(0xFF4C735E);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bgDark,
      primaryColor: primaryEmerald,
      colorScheme: const ColorScheme.dark(
        primary: primaryEmerald,
        secondary: primaryBerry,
        surface: bgCardDark,
        onSurface: textLight,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(ThemeData.dark().textTheme).copyWith(
        displayLarge: GoogleFonts.plusJakartaSans(color: textLight, fontWeight: FontWeight.bold, fontSize: 32),
        titleLarge: GoogleFonts.plusJakartaSans(color: textLight, fontWeight: FontWeight.w700, fontSize: 22),
        bodyLarge: GoogleFonts.plusJakartaSans(color: textLight, fontSize: 16),
        bodyMedium: GoogleFonts.plusJakartaSans(color: textMutedLight, fontSize: 14),
      ),
      cardTheme: CardThemeData(
        color: bgCardDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: bgCardBorderDark, width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: bgDark,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: textLight),
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: bgLight,
      primaryColor: primaryEmerald,
      colorScheme: const ColorScheme.light(
        primary: primaryEmerald,
        secondary: primaryBerry,
        surface: bgCardLight,
        onSurface: textDark,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(ThemeData.light().textTheme).copyWith(
        displayLarge: GoogleFonts.plusJakartaSans(color: textDark, fontWeight: FontWeight.bold, fontSize: 32),
        titleLarge: GoogleFonts.plusJakartaSans(color: textDark, fontWeight: FontWeight.w700, fontSize: 22),
        bodyLarge: GoogleFonts.plusJakartaSans(color: textDark, fontSize: 16),
        bodyMedium: GoogleFonts.plusJakartaSans(color: textMutedDark, fontSize: 14),
      ),
      cardTheme: CardThemeData(
        color: bgCardLight,
        elevation: 2,
        shadowColor: const Color(0x0D000000),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: bgCardBorderLight, width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: bgLight,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: textDark),
      ),
    );
  }
}
