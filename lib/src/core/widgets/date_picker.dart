import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';

/// Custom Date Picker Utilities using showDatePicker
class CustomDatePicker {
  /// Basic custom date picker with primary theme
  static Future<DateTime?> show(BuildContext context, {DateTime? initialDate, DateTime? firstDate, DateTime? lastDate, String? helpText, String? cancelText, String? confirmText}) async {
    return await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2100),
      helpText: helpText ?? 'Select Date',
      cancelText: cancelText ?? 'Cancel',
      confirmText: confirmText ?? 'OK',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: AppColors.primary, onPrimary: Colors.white, onSurface: Colors.black),
            textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: AppColors.primary)),
          ),
          child: child!,
        );
      },
    );
  }

  /// Date picker for selecting future dates only (from today onwards)
  static Future<DateTime?> showFutureDatePicker(BuildContext context, {DateTime? initialDate, DateTime? lastDate, String? helpText}) async {
    final now = DateTime.now();
    return await showDatePicker(
      context: context,
      initialDate: initialDate ?? now,
      firstDate: now,
      lastDate: lastDate ?? DateTime(2100),
      helpText: helpText ?? 'Select Future Date',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: AppColors.primary, onPrimary: Colors.white, onSurface: Colors.black),
            textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: AppColors.primary)),
          ),
          child: child!,
        );
      },
    );
  }

  /// Date picker for selecting past dates only (up to today)
  static Future<DateTime?> showPastDatePicker(BuildContext context, {DateTime? initialDate, DateTime? firstDate, String? helpText}) async {
    final now = DateTime.now();
    return await showDatePicker(
      context: context,
      initialDate: initialDate ?? now,
      firstDate: firstDate ?? DateTime(1900),
      lastDate: now,
      helpText: helpText ?? 'Select Past Date',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: AppColors.primary, onPrimary: Colors.white, onSurface: Colors.black),
            textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: AppColors.primary)),
          ),
          child: child!,
        );
      },
    );
  }

  /// Date picker for selecting date of birth (18+ years)
  static Future<DateTime?> showDateOfBirthPicker(BuildContext context, {DateTime? initialDate, int minimumAge = 18, String? helpText}) async {
    final now = DateTime.now();
    final maxDate = DateTime(now.year - minimumAge, now.month, now.day);

    return await showDatePicker(
      context: context,
      initialDate: initialDate ?? maxDate,
      firstDate: DateTime(1900),
      lastDate: maxDate,
      helpText: helpText ?? 'Select Date of Birth',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: AppColors.primary, onPrimary: Colors.white, onSurface: Colors.black),
            textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: AppColors.primary)),
          ),
          child: child!,
        );
      },
    );
  }

  /// Date picker with custom color scheme
  static Future<DateTime?> showWithCustomTheme(BuildContext context, {DateTime? initialDate, DateTime? firstDate, DateTime? lastDate, Color? primaryColor, Color? backgroundColor, String? helpText}) async {
    return await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2100),
      helpText: helpText ?? 'Select Date',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: primaryColor ?? AppColors.primary, onPrimary: Colors.white, onSurface: Colors.black, background: backgroundColor ?? Colors.white),
            textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: primaryColor ?? AppColors.primary)),
            dialogBackgroundColor: backgroundColor ?? Colors.white,
          ),
          child: child!,
        );
      },
    );
  }

  /// Date picker for selecting date within specific range
  static Future<DateTime?> showDateRangePicker(BuildContext context, {required DateTime firstDate, required DateTime lastDate, DateTime? initialDate, String? helpText}) async {
    return await showDatePicker(
      context: context,
      initialDate: initialDate ?? (DateTime.now().isAfter(firstDate) && DateTime.now().isBefore(lastDate) ? DateTime.now() : firstDate),
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: helpText ?? 'Select Date',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: AppColors.primary, onPrimary: Colors.white, onSurface: Colors.black),
            textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: AppColors.primary)),
          ),
          child: child!,
        );
      },
    );
  }

  /// Date picker with year picker mode
  static Future<DateTime?> showYearPicker(BuildContext context, {DateTime? initialDate, DateTime? firstDate, DateTime? lastDate}) async {
    return await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2100),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      helpText: 'Select Year',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: AppColors.primary, onPrimary: Colors.white, onSurface: Colors.black),
            textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: AppColors.primary)),
          ),
          child: child!,
        );
      },
    );
  }

  /// Date picker with input mode (keyboard entry)
  static Future<DateTime?> showInputModePicker(BuildContext context, {DateTime? initialDate, DateTime? firstDate, DateTime? lastDate, String? helpText}) async {
    return await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2100),
      initialEntryMode: DatePickerEntryMode.input,
      helpText: helpText ?? 'Enter Date',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: AppColors.primary, onPrimary: Colors.white, onSurface: Colors.black),
            textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: AppColors.primary)),
          ),
          child: child!,
        );
      },
    );
  }

  /// Dark theme date picker
  static Future<DateTime?> showDarkThemePicker(BuildContext context, {DateTime? initialDate, DateTime? firstDate, DateTime? lastDate, String? helpText}) async {
    return await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2100),
      helpText: helpText ?? 'Select Date',
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(primary: AppColors.primary, onPrimary: Colors.white, surface: Colors.grey.shade900, onSurface: Colors.white),
            dialogBackgroundColor: Colors.grey.shade900,
            textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: AppColors.primary)),
          ),
          child: child!,
        );
      },
    );
  }
}
