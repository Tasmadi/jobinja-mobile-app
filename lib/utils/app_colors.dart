import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2FC6B3);
  static const Color secondary = Color(0xFF3AAFE7);
  static const Color accent = Color(0xFF22C7A9);
  static const Color background = Color(0xFFF5F8F9);
  static const Color surface = Colors.white;
  static const Color surfaceSoft = Color(0xFFEAF8F6);
  static const Color surfaceSoftBlue = Color(0xFFEAF6FC);
  static const Color border = Color(0xFFDCE7E8);
  static const Color textPrimary = Color(0xFF2D2D2D);
  static const Color textSecondary = Color(0xFF6C7A80);
  static const Color iconMuted = Color(0xFF8CA0A6);
  static const Color topBar = Color(0xFF3B3B3B);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.centerRight,
    end: Alignment.centerLeft,
    colors: [
      secondary,
      primary,
    ],
  );
}
