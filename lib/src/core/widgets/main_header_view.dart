import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';

class MainHeaderView extends StatelessWidget {
  final Widget child;
  const MainHeaderView({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: .30), blurRadius: 24, offset: const Offset(0, 8))],
      ),
      child: Stack(
        children: [
          // Decorative rings
          _ring(200, top: -70, right: -70, opacity: .10),
          _ring(130, top: -30, right: -30, opacity: .16),
          _ring(70, top: 10, right: 10, opacity: .22),
          // Bubbles
          _bubble(10, top: 32, left: 60),
          _bubble(6, top: 68, left: 42),
          _bubble(8, top: 52, left: 108),

          Padding(padding: const EdgeInsets.fromLTRB(20, 24, 20, 24), child: child),
        ],
      ),
    );
  }

  Widget _ring(double size, {double? top, double? right, required double opacity}) {
    return Positioned(
      top: top,
      right: right,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: opacity), width: 1.5),
        ),
      ),
    );
  }

  Widget _bubble(double size, {required double top, required double left}) {
    return Positioned(
      top: top,
      left: left,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: .28),
          border: Border.all(color: Colors.white.withValues(alpha: .6), width: 1),
        ),
      ),
    );
  }
}
