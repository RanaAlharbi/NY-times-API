import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData theme = ThemeData(
    //App bar
    appBarTheme: AppBarTheme(
      centerTitle: true,
      titleTextStyle: const TextStyle(
        fontSize: 20,
        color: Colors.white,
        fontWeight: FontWeight.w500,
      ),
      backgroundColor: Color(0xFF8EC3B0),
    ),

    //Chip
    chipTheme: ChipThemeData(
      backgroundColor: Color(0xFFF8F6F4),
      selectedColor: Color(0xFFCFE8DC),
      labelStyle: TextStyle(
        color: Color(0xFF2E2E2E),
        fontWeight: FontWeight.w500,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
      showCheckmark: false,
    ),

    // Navigation Bar
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
  );
}
