import 'package:flutter/material.dart';

class AppColor {

  static const Color primaryBlue = Color(0xFF1E88E5);
  static const Color darkBlue = Color(0xFF0D47A1);
  static const Color iconBlue = Color(0xFF64B5F6);
  static const Color accentBlue = Color(0xFF2196F3);
  static const Color gradientTop = Color(0xFF4A90D9);
  static const Color gradientBottom = Color(0xFFB3D9F2);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color cardSoft = Color(0xFFF2F7FC);
  static const Color white = Colors.white;
  static const Color amber = Colors.amber;
  static const Color textDark = Color(0xFF1A2B3C);
  static const Color textSoft = Color(0xFF5A6B7B);
  static Color whiteA(int alpha) => Colors.white.withAlpha(alpha);
  static Color blackA(int alpha) => Colors.black.withAlpha(alpha);
  static Color primaryA(int alpha) => primaryBlue.withAlpha(alpha);
}