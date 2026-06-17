import 'package:flutter/material.dart';

class AppTheme {
  static const Color trinityRed = Color(0xFFA6192E);
  static const Color trinityGray = Color(0xFF6D6E71);

  static ThemeData theme = ThemeData(
    primaryColor: trinityRed,
    colorScheme: ColorScheme.fromSeed(
      seedColor: trinityRed,
      primary: trinityRed,
      secondary: trinityGray,
    ),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: trinityRed,
      foregroundColor: Colors.white,
      elevation: 2,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: trinityRed,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
  );
}
