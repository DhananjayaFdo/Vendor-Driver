import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/widgets/widgets.dart';

class LoginHero extends StatelessWidget {
  final AnimationController driftCtrl;
  const LoginHero({super.key, required this.driftCtrl});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Gradient background
        Container(
          height: 260,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [AppColors.primary, AppColors.primaryLight], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
          ),
        ),

        // Decorative rings
        Positioned(top: -60, right: -50, child: Ring(260, .14)),
        Positioned(top: -30, right: -20, child: Ring(170, .18)),
        Positioned(top: 5, right: 15, child: Ring(100, .22)),

        // Floating soap-bubble-style dots
        Positioned(top: 22, left: 44, child: FloatDot(13, delay: 0)),
        Positioned(top: 62, left: 86, child: FloatDot(7, delay: 500)),
        Positioned(top: 44, left: 136, child: FloatDot(10, delay: 280)),
        Positioned(top: 88, left: 56, child: FloatDot(5, delay: 750)),

        // Drifting gear icon top-right corner
        Positioned(
          top: -10,
          right: -10,
          child: AnimatedBuilder(
            animation: driftCtrl,
            builder: (_, _) => Transform.translate(
              offset: Offset(0, driftCtrl.value * -12),
              child: Opacity(opacity: .12, child: const Icon(Icons.settings_rounded, size: 90, color: Colors.white)),
            ),
          ),
        ),

        // Content
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(26, 18, 26, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo mark
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white.withValues(alpha: .18),
                    border: Border.all(color: AppColors.white.withValues(alpha: .45), width: 2),
                  ),
                  child: const Center(child: Icon(Icons.dry_cleaning_rounded, color: AppColors.white, size: 28)),
                ),

                const SizedBox(height: 16),

                const Text(
                  'WashWave',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -.3),
                ),
                const SizedBox(height: 3),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .18),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withValues(alpha: .3)),
                  ),
                  child: const Text(
                    'DRIVER PORTAL',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 2.2),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
