import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF2E7D32), // Forest Green
      primary: const Color(0xFF2E7D32),
      secondary: const Color(0xFF81C784),
      surface: const Color(0xFFF1F8E9),
    ),
    fontFamily: 'Roboto', // Fallback for Web
    textTheme: GoogleFonts.outfitTextTheme(),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
    ),
  );
}
