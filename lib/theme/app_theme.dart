import 'package:flutter/material.dart';

class AppTheme {
  // Warna Utama (Monokromatik)
  static const Color black = Color(0xFF0F0F0F);
  static const Color darkGrey = Color(0xFF1E1E1E);
  static const Color mediumGrey = Color(0xFF2A2A2A);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color white = Color(0xFFFFFFFF);
  
  // Aksen Lembut
  static const Color accentGrey = Color(0xFF8E8E8E);

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: black,
      scaffoldBackgroundColor: lightGrey,
      fontFamily: 'Montserrat', // Menggunakan font modern (pastikan di pubspec kalau ada, atau default Roboto di DartPad)
      textTheme: const TextTheme(
        headlineLarge: TextStyle(color: black, fontWeight: FontWeight.bold, fontSize: 32),
        headlineMedium: TextStyle(color: black, fontWeight: FontWeight.w700, fontSize: 24),
        titleLarge: TextStyle(color: black, fontWeight: FontWeight.w600, fontSize: 20),
        bodyLarge: TextStyle(color: darkGrey, fontSize: 16),
        bodyMedium: TextStyle(color: accentGrey, fontSize: 14),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: lightGrey,
        elevation: 0,
        iconTheme: IconThemeData(color: black),
        titleTextStyle: TextStyle(color: black, fontWeight: FontWeight.bold, fontSize: 20),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: black,
          foregroundColor: white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }
}
