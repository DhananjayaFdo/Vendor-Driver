import 'package:flutter/material.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

class EarningsSummaryWidget extends StatelessWidget {
  final String todayEarnings;
  final String todayTrips;
  final double rating;

  const EarningsSummaryWidget({
    super.key,
    required this.todayEarnings,
    required this.todayTrips,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _MetricTile(
          label: 'Today',
          value: todayEarnings,
          icon: Icons.payments_rounded,
        ),
        _Divider(),
        _MetricTile(
          label: 'Trips',
          value: todayTrips,
          icon: Icons.local_shipping_rounded,
        ),
        _Divider(),
        _MetricTile(
          label: 'Rating',
          value: '⭐ ${rating.toStringAsFixed(1)}',
          icon: null,
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 32,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: Colors.white.withValues(alpha: .25),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;

  const _MetricTile({
    required this.label,
    required this.value,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.textStyleXtraSmall?.copyWith(
              color: Colors.white60,
              letterSpacing: 0.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: context.textStyleSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
