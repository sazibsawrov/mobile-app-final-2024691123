import 'package:flutter/material.dart';

class AppTheme {
  static const primaryColor = Color(0xFF192B40);
  static const backgroundColor = Color(0xFFF8F6F1);
  static const secondaryColor = Color(0xFFFFE8D6);
  static final lightTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundColor,
      colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE47B35), primary: const Color(0xFFB95015)),
      appBarTheme: const AppBarTheme(
          backgroundColor: backgroundColor,
          foregroundColor: primaryColor,
          elevation: 0));
}
