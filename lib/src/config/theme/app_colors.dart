import 'package:flutter/material.dart';

class AppColors {
  // main colors
  static const Color black = Colors.black;
  static const Color white = Colors.white;
  static const Color scaffold = Color(0xFFeef4f8);
  static const Color cardGray = Color(0xFFF9FAFB);

  /// Alerts
  static const Color success = Color(0xFF00C566);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFACC15);

  /// gray scale
  static const Color grey10 = Color(0xfffcfcfc);
  static const Color grey20 = Color(0xFFECF1F6);
  static const Color grey30 = Color(0xFFE3E9ED);
  static const Color grey40 = Color(0xFFD1D8DD);
  static const Color grey50 = Color(0xFFBFC6CC);
  static const Color grey60 = Color(0xFF9CA4AB);
  static const Color grey70 = Color(0xFF78828A);
  static const Color grey80 = Color(0xFF66707A);
  static const Color grey90 = Color(0xFF434E58);
  static const Color grey100 = Color(0xFF171725);

  // Primary
  static const Color primary = Color(0xFF0F766E);
  static const Color primaryLight = Color(0xFF14B8A6);
  static const Color primaryDark = Color(0xFF0D5C56);
  static const Color primaryAccent = Color(0xFF2DD4BF);

  // Backgrounds
  static const Color surface = Color(0xFFF0FDFB);
  static const Color fieldBg = Color(0xFFE6FAF8);
  static const Color foam = Color(0xFFCCFBF1);

  // Text
  static const Color text = Color(0xFF134E4A);
  static const Color muted = Color(0xFF64748B);

  // UI
  static const Color border = Color(0xFF99F6E4);

  // Status
  static const Color amber = Color(0xFFF59E0B);
  static const Color amberLight = Color(0xFFFEF3C7);
  static const Color amberBorder = Color(0xFFFDE68A);
  static const Color green = Color(0xFF10B981);
  static const Color red = Color(0xFFEF4444);
  static const orange = Color(0xFFFF9800);

  static const primaryGradient = LinearGradient(
    colors: [AppColors.primary, AppColors.primaryLight],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
