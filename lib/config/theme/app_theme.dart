import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const Color _primary = Colors.orangeAccent;

  static final RoundedRectangleBorder _buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(8.0),
  );

  static final OutlinedButtonThemeData _outlinedButtonTheme =
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: _buttonShape,
          side: const BorderSide(color: _primary),
        ),
      );

  static final ElevatedButtonThemeData _elevatedButtonTheme =
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: _buttonShape,
          backgroundColor: _primary,
          foregroundColor: Colors.white,
        ),
      );

  static final ThemeData lightTheme = ThemeData(
    canvasColor: Colors.grey.shade50,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _primary,
      primary: _primary,
      onPrimary: Colors.white,
      surface: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: _primary,
      foregroundColor: Colors.black,
    ),
    outlinedButtonTheme: _outlinedButtonTheme,
    elevatedButtonTheme: _elevatedButtonTheme,
  );

  static final ThemeData darkTheme = ThemeData(
    canvasColor: Colors.black,
    primaryColor: _primary,
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: _primary,
      primary: _primary,
      onPrimary: Colors.white,
      surface: const Color(0xFF272727),
    ),
    outlinedButtonTheme: _outlinedButtonTheme,
    elevatedButtonTheme: _elevatedButtonTheme,
  );
}
