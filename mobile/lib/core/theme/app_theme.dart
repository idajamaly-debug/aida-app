import 'package:flutter/material.dart';

class AppTheme {
  static const gold = Color(0xFFD6B25E);
  static const navy = Color(0xFF071427);
  static ThemeData dark() => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF05070A),
        colorScheme: const ColorScheme.dark(primary: gold, secondary: navy, surface: Color(0xFF101723)),
        cardTheme: CardThemeData(color: const Color(0xFF101723), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))),
        elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(backgroundColor: gold, foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)))),
      );
}
