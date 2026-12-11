import 'package:flutter/material.dart';

abstract final class AppTheme {
  // СВЕТЛАЯ ТЕМА
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.lightGreen,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFF6F9F2),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.lightGreen,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    listTileTheme: const ListTileThemeData(
      iconColor: Colors.lightGreen,
      textColor: Colors.black87,
    ),
    iconTheme: const IconThemeData(color: Colors.lightGreen),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(fontSize: 15, color: Colors.black87),
      titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.lightGreen,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
  );

  // ТЁМНАЯ ТЕМА
  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.green.shade800,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF121611),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.green.shade900,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFF1E241D),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    listTileTheme: const ListTileThemeData(
      iconColor: Colors.lightGreen,
      textColor: Colors.white,
    ),
    iconTheme: const IconThemeData(color: Colors.lightGreen),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(fontSize: 15, color: Colors.white70),
      titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green.shade800,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
  );
}
