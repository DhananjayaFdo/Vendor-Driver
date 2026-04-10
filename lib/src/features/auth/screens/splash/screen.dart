import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/constants/constants.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';
import 'package:laundry_driver/src/core/services/services.dart';
import 'package:laundry_driver/src/core/widgets/widgets.dart';
import 'package:laundry_driver/src/features/auth/cubit/user_cubit.dart';
import 'package:laundry_driver/src/features/screens.dart';

class VendorSplashScreen extends StatefulWidget {
  static const String route = "splash";
  const VendorSplashScreen({super.key});

  @override
  State<VendorSplashScreen> createState() => _VendorSplashScreenState();
}

class _VendorSplashScreenState extends State<VendorSplashScreen> with TickerProviderStateMixin {
  final consumer = getIt<UserCubit>();
  final storage = getIt<SecureStorageService>();

  // Logo entrance
  late final AnimationController _logoCtrl;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;

  // Tagline entrance (delayed)
  late final AnimationController _tagCtrl;
  late final Animation<double> _tagFade;
  late final Animation<Offset> _tagSlide;

  // Continuous slow pulse on the outer ring
  late final AnimationController _pulseCtrl;
  late final Animation<double> _pulse;

  // Gear spin
  late final AnimationController _gearCtrl;

  @override
  void initState() {
    super.initState();

    _logoCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 700))..forward();
    _logoScale = CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut).drive(Tween(begin: 0.4, end: 1.0));
    _logoFade = CurvedAnimation(parent: _logoCtrl, curve: Curves.easeOut);

    _tagCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _tagFade = CurvedAnimation(parent: _tagCtrl, curve: Curves.easeOut);
    _tagSlide = Tween<Offset>(begin: const Offset(0, .3), end: Offset.zero).animate(CurvedAnimation(parent: _tagCtrl, curve: Curves.easeOut));

    // Delay tagline until logo lands
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) _tagCtrl.forward();
    });

    _pulseCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200))..repeat(reverse: true);
    _pulse = CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut);

    _gearCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 10))..repeat();

    _loadInitials();
  }

  void _loadInitials() async {
    final userID = await storage.readData(Queries.userID);

    if (userID == null) {
      context.goNamed(LoginScreen.route);
      return;
    }

    bool isUseSuccess = await consumer.getUser();
    if (isUseSuccess) {
      context.goNamed(DriverHomeScreen.route);
      return;
    } else {
      context.goNamed(LoginScreen.route);
      return;
    }
  }

  @override
  void dispose() {
    _logoCtrl.dispose();
    _tagCtrl.dispose();
    _pulseCtrl.dispose();
    _gearCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [AppColors.primary, AppColors.primaryLight], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
          child: Stack(
            children: [
              // ── Decorative rings (top-right) ──────────────────────────
              Positioned(top: -80, right: -80, child: Ring(300, .1)),
              Positioned(top: -40, right: -40, child: Ring(190, .14)),
              Positioned(top: 10, right: 10, child: Ring(100, .18)),

              // ── Decorative rings (bottom-left) ───────────────────────
              Positioned(bottom: -60, left: -60, child: Ring(260, .08)),
              Positioned(bottom: -20, left: -20, child: Ring(160, .12)),

              // ── Floating dots ────────────────────────────────────────
              Positioned(top: 80, left: 50, child: FloatDot(8, delay: 0)),
              Positioned(top: 140, left: 110, child: FloatDot(5, delay: 400)),
              Positioned(top: 60, left: 200, child: FloatDot(10, delay: 200)),
              Positioned(bottom: 120, right: 60, child: FloatDot(7, delay: 600)),
              Positioned(bottom: 180, right: 130, child: FloatDot(5, delay: 300)),

              // ── Slow spinning gear (background, bottom-right) ────────
              Positioned(
                bottom: -30,
                right: -30,
                child: AnimatedBuilder(
                  animation: _gearCtrl,
                  builder: (_, _) => Transform.rotate(
                    angle: _gearCtrl.value * 2 * math.pi,
                    child: Opacity(opacity: .07, child: Icon(Icons.settings_rounded, size: 160, color: Colors.white)),
                  ),
                ),
              ),

              // ── Logo + brand ──────────────────────────────────────────
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Logo mark
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        // FadeTransition(
                        //   opacity: _logoFade,
                        //   child: ScaleTransition(
                        //     scale: _logoScale,
                        //     child: VendorLogoMark(gearCtrl: _gearCtrl),
                        //   ),
                        // ),

                        // ── Pulsing outer halo behind logo ────────────────────────
                        Center(
                          child: AnimatedBuilder(
                            animation: _pulse,
                            builder: (_, _) => Container(
                              width: 170 + _pulse.value * 22,
                              height: 170 + _pulse.value * 22,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withValues(alpha: .06 - _pulse.value * .04),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // App name
                    FadeTransition(
                      opacity: _logoFade,
                      child: Text(
                        'WashWave',
                        style: context.textStyleH3?.copyWith(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -.5),
                      ),
                    ),
                    const SizedBox(height: 4),
                    FadeTransition(
                      opacity: _logoFade,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withValues(alpha: .3)),
                        ),
                        child: const Text(
                          'VENDOR PORTAL',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 2.5),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Tagline
                    SlideTransition(
                      position: _tagSlide,
                      child: FadeTransition(
                        opacity: _tagFade,
                        child: Text(
                          'Manage your laundry business\nsmarter, faster.',
                          textAlign: TextAlign.center,
                          style: context.textStyleMedium?.copyWith(color: Colors.white.withValues(alpha: .72), height: 1.57),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Loading indicator (bottom) ─────────────────────────────
              Positioned(
                bottom: 54,
                left: 0,
                right: 0,
                child: FadeTransition(
                  opacity: _tagFade,
                  child: Column(
                    children: [
                      SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white.withValues(alpha: .55))),
                      const SizedBox(height: 10),
                      Text('Loading your workspace…', style: context.textStyleXtraSmall?.copyWith(color: Colors.white.withValues(alpha: .45), letterSpacing: .5)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
