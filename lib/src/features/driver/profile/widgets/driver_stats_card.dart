import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

class DriverStatsCard extends StatelessWidget {
  final String totalDeliveries;
  final double rating;
  final String memberSince;

  const DriverStatsCard({
    super.key,
    required this.totalDeliveries,
    required this.rating,
    required this.memberSince,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.grey30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: .10),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.bar_chart_rounded, size: 16, color: AppColors.primary),
                ),
                const SizedBox(width: 10),
                Text(
                  'Stats',
                  style: context.textStyleLarge?.copyWith(
                    color: AppColors.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: AppColors.grey30),

          // Stat tiles row
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
            child: Row(
              children: [
                _StatTile(
                  icon: Icons.local_shipping_rounded,
                  iconColor: AppColors.primary,
                  label: 'Deliveries',
                  value: totalDeliveries,
                ),
                _VertDivider(),
                _StatTile(
                  icon: Icons.star_rounded,
                  iconColor: AppColors.amber,
                  label: 'Rating',
                  value: rating.toStringAsFixed(1),
                ),
                _VertDivider(),
                _StatTile(
                  icon: Icons.calendar_today_rounded,
                  iconColor: AppColors.primaryLight,
                  label: 'Member since',
                  value: memberSince,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _StatTile({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 22, color: iconColor),
          const SizedBox(height: 6),
          Text(
            value,
            style: context.textStyleLarge?.copyWith(
              color: AppColors.text,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: context.textStyleXtraSmall?.copyWith(color: AppColors.muted),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _VertDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 52,
      color: AppColors.grey30,
      margin: const EdgeInsets.symmetric(horizontal: 4),
    );
  }
}
