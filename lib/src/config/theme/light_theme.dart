import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

class LightTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    primarySwatch: AppColors.primary.toMaterialColor(),
    scaffoldBackgroundColor: AppColors.surface,
    colorScheme: ColorScheme.fromSwatch(errorColor: AppColors.error, primarySwatch: AppColors.primary.toMaterialColor()),
    textTheme: GoogleFonts.latoTextTheme(AppTextTheme.fallback().toTextTheme()),
    textButtonTheme: TextButtonThemeData(style: ButtonStyle(padding: WidgetStateProperty.all(EdgeInsets.zero))),
  );
}
