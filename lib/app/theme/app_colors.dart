import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF11643B);
  static const Color secondary = Color(0xFF0C4A2C);
  static const Color emerald = Color(0xFF1FA458);

  static const Color brandOnDark = Color(0xFF34D399);

  static Color brand(Brightness brightness) =>
      brightness == Brightness.dark ? brandOnDark : primary;

  static Color brandSurface(Brightness brightness) =>
      brightness == Brightness.dark
      ? brandOnDark.withValues(alpha: 0.16)
      : pastelGreen;

  static const Color success = Color(0xFF1FA458);
  static const Color discount = Color(0xFFEF4444);
  static const Color rating = Color(0xFFF5A623);

  static const Color splashTop = Color(0xFF0E4630);
  static const Color splashBottom = Color(0xFF08291C);

  static const Color background = Color(0xFFFFFFFF);
  static const Color card = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF4F6F8);
  static const Color textPrimary = Color(0xFF1A1D21);
  static const Color textSecondary = Color(0xFF8A8F98);
  static const Color border = Color(0xFFEDEFF2);

  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkCard = Color(0xFF1E293B);
  static const Color darkSurface = Color(0xFF334155);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  static const Color darkBorder = Color(0xFF334155);

  static const Color pastelBlue = Color(0xFFEFF6FF);
  static const Color pastelAmber = Color(0xFFFEF3C7);
  static const Color pastelGreen = Color(0xFFECFDF5);
  static const Color pastelPink = Color(0xFFFDF2F8);

  static const Color categoryTile = Color(0xFFF3F1ED);

  static const Color heroGreen = Color(0xFF22372E);
  static const Color heroGreenDark = Color(0xFF15251E);
  static const Color heroLabel = Color(0xFFA7C5B5);

  static const Color sage = Color(0xFFE7EFE6);

  static const Color collectionAmberBg = Color(0xFFFBEFD9);
  static const Color collectionAmberAccent = Color(0xFFF5A623);
  static const Color collectionPinkBg = Color(0xFFFBE5DF);
  static const Color collectionPinkAccent = Color(0xFFE0796A);
  static const Color collectionPinkTitle = Color(0xFFB23A2E);
}
