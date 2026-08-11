import 'package:flutter/material.dart';

class AppPallete {
  // =========================
  // Primary Colors
  // =========================

  static const Color primary = Color(0xFF5C68F4);
  static const Color primaryLight = Color(0xFF8070F4);
  static const Color primaryDark = Color(0xFF5860E8);
  static const Color secondary = Color(0xFF8B5CF6);


  static const Color primarySoft = Color(0xFFE8E8FC);
  static const Color primaryVerySoft = Color(0xFFF0F0FF);
  static const Color transparent = Colors.transparent;

  // =========================
  // Background
  // =========================

  static const Color background = Color(0xFFF0F0F8);
  static const Color surface = Color(0xFFF8F8F8);
  static const Color white = Color(0xFFFFFFFF);

  // =========================
  // Text
  // =========================

  static const Color textPrimary = Color(0xFF14213D);
  static const Color textSecondary = Color(0xFF7F8DB0);
  static const Color textHint = Color(0xFFA6AFCC);

  // =========================
  // Borders
  // =========================

  static const Color border = Color(0xFFD0D4FC);
  static const Color borderLight = Color(0xFFE5E7F5);

  // =========================
  // Status
  // =========================

  static const Color success = Color(0xFF22C55E);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // =========================
  // Gradients
  // =========================

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color(0xFF586CF3),
      Color(0xFF8058F9),
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}