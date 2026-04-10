import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';

class ShrimmerCard extends StatelessWidget {
  final double? height;
  final double? width;
  final BorderRadiusGeometry? borderRadius;
  const ShrimmerCard({super.key, this.height, this.width, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(color: AppColors.grey20, borderRadius: borderRadius),
    );
  }
}

class ShimmerBoxWithAnim extends StatelessWidget {
  final double width;
  final double height;
  final Animation<double> anim;
  final double borderRadius;
  final Color? baseColor;
  final Color? highlightColor;

  const ShimmerBoxWithAnim({super.key, required this.width, required this.height, required this.anim, this.borderRadius = 6, this.baseColor, this.highlightColor});

  @override
  Widget build(BuildContext context) {
    final base = baseColor ?? const Color(0xFFECF1F6);
    final highlight = highlightColor ?? const Color(0xFFDDE5EC);

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight, colors: [base, highlight, base], stops: [(anim.value - 0.4).clamp(0.0, 1.0), anim.value.clamp(0.0, 1.0), (anim.value + 0.4).clamp(0.0, 1.0)]),
      ),
    );
  }
}
