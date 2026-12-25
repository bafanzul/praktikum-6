import 'package:flutter/material.dart';

ThemeData planTheme() => ThemeData(
  colorSchemeSeed: const Color(0xFF6054A4),
  scaffoldBackgroundColor: const Color(0xFFF9F7FC),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFEAE3FA),
    foregroundColor: Color(0xFF2B2343),
  ),
  inputDecorationTheme: const InputDecorationTheme(
    border: OutlineInputBorder(),
    filled: true,
    fillColor: Colors.white,
  ),
);
