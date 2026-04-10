import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

class JobHistoryCard extends StatelessWidget {
  final String orderNumber;
  final String vendorName;
  final String status;
  final Color statusColor;
  final String statusLabel;
  final String dateTime;
  final String deliveryCharge;
  final VoidCallback? onTap;

  const JobHistoryCard({
    super.key,
    required this.orderNumber,
    required this.vendorName,
    required this.status,
    required this.statusColor,
    required this.statusLabel,
    required this.dateTime,
    required this.deliveryCharge,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border(left: BorderSide(color: statusColor, width: 4)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 13, 16, 13),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order + status pill
              Row(
                children: [
                  Text(
                    orderNumber,
                    style: context.textStyleLarge?.copyWith(
                      color: AppColors.text,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  _StatusBadge(label: statusLabel, color: statusColor),
                ],
              ),
              const SizedBox(height: 5),

              // Vendor name
              Row(
                children: [
                  Icon(Icons.store_rounded, size: 13, color: AppColors.grey60),
                  const SizedBox(width: 4),
                  Text(
                    vendorName,
                    style: context.textStyleSmall?.copyWith(color: AppColors.muted),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Date + amount
              Row(
                children: [
                  Icon(Icons.schedule_rounded, size: 13, color: AppColors.grey50),
                  const SizedBox(width: 4),
                  Text(
                    dateTime,
                    style: context.textStyleXtraSmall?.copyWith(color: AppColors.grey60),
                  ),
                  const Spacer(),
                  Text(
                    deliveryCharge,
                    style: context.textStyleSmall?.copyWith(
                      color: AppColors.green,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: .30), width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: color,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}
