import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

class LoadingOverlay extends StatelessWidget {
  final String? message;

  const LoadingOverlay({super.key, this.message});

  /// Wrap any widget with this overlay
  static Widget wrap({required Widget child, required bool isLoading, String? message}) {
    return Stack(
      children: [
        child,
        if (isLoading) LoadingOverlay(message: message),
      ],
    );
  }

  /// Show imperatively over current route
  static Future<void> show(BuildContext context, {String? message}) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: .45),
      builder: (_) => LoadingOverlay(message: message),
    );
  }

  static void hide(BuildContext context) {
    if (Navigator.canPop(context)) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: .45),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: .18), blurRadius: 32, offset: const Offset(0, 8))],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Gradient spinner ring
              SizedBox(
                width: 56,
                height: 56,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 56,
                      height: 56,
                      child: CircularProgressIndicator(strokeWidth: 3.5, valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryLight), backgroundColor: AppColors.foam),
                    ),
                    // Inner icon
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
                      child: const Center(child: Text('🧺', style: TextStyle(fontSize: 16))),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text(
                message ?? 'Loading...',
                style: context.textStyleMedium?.copyWith(fontWeight: FontWeight.w700, color: AppColors.text),
              ),
              const SizedBox(height: 6),
              Text(
                'Please wait a moment',
                style: context.textStyleXtraSmall?.copyWith(color: AppColors.muted, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
