import 'package:flutter/material.dart';

const Color kBg = Color(0xFF0A0E1A);
const Color kSurface = Color(0xFF111827);
const Color kCard = Color(0xFF1A2235);
const Color kAccent = Color(0xFF6C63FF);
const Color kAccent2 = Color(0xFF00D4FF);
const Color kText = Color(0xFFE2E8F0);
const Color kTextMuted = Color(0xFF94A3B8);

ThemeData buildTheme() => ThemeData(
  scaffoldBackgroundColor: kBg,
  colorScheme: const ColorScheme.dark(
    primary: kAccent,
    secondary: kAccent2,
    surface: kSurface,
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      color: kText,
      fontFamily: 'Inter',
      fontWeight: FontWeight.bold,
    ),
    displayMedium: TextStyle(
      color: kText,
      fontFamily: 'Inter',
      fontWeight: FontWeight.bold,
    ),
    headlineMedium: TextStyle(
      color: kText,
      fontFamily: 'Inter',
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(color: kText, fontFamily: 'Inter'),
    bodyMedium: TextStyle(color: kTextMuted, fontFamily: 'Inter'),
  ),
  useMaterial3: true,
);
