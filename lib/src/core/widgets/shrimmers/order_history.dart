import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/widgets/widgets.dart';

class OrderHistoryShrimmer extends StatelessWidget {
  const OrderHistoryShrimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ShrimmerAnimation(
      builder: (anim) => ListView.builder(padding: const EdgeInsets.all(15.0), itemCount: 5, itemBuilder: (context, index) => _card(anim)),
    );
  }

  Container _card(Animation<double> anim) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border, width: 1.5),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // ── Coloured stripe placeholder ─────────────────────────────
            ShimmerBoxWithAnim(width: 4, height: double.infinity, anim: anim),

            // ── Card body ───────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(13),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Order number + status badge
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ShimmerBoxWithAnim(width: 90, height: 14, anim: anim),
                        ShimmerBoxWithAnim(width: 88, height: 24, anim: anim),
                      ],
                    ),

                    const SizedBox(height: 7),

                    // Date line
                    ShimmerBoxWithAnim(width: 120, height: 11, anim: anim),

                    // Divider
                    Container(height: 1, color: AppColors.border, margin: const EdgeInsets.symmetric(vertical: 9)),

                    // Pickup address row
                    Row(
                      children: [
                        ShimmerBoxWithAnim(width: 14, height: 14, anim: anim),
                        const SizedBox(width: 6),
                        ShimmerBoxWithAnim(width: 170, height: 12, anim: anim),
                      ],
                    ),
                    const SizedBox(height: 6),

                    // Delivery address row
                    Row(
                      children: [
                        ShimmerBoxWithAnim(width: 14, height: 14, anim: anim),
                        const SizedBox(width: 6),
                        ShimmerBoxWithAnim(width: 155, height: 12, anim: anim),
                      ],
                    ),

                    // Divider
                    Container(height: 1, color: AppColors.border, margin: const EdgeInsets.symmetric(vertical: 9)),

                    // Footer: items · pay pill · total
                    Row(
                      children: [
                        ShimmerBoxWithAnim(width: 60, height: 12, anim: anim),
                        const Spacer(),
                        ShimmerBoxWithAnim(width: 48, height: 22, anim: anim),
                        const SizedBox(width: 8),
                        ShimmerBoxWithAnim(width: 66, height: 15, anim: anim),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
