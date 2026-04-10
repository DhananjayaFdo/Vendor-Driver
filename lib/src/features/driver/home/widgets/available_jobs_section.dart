import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

class AvailableJobsSectionWidget extends StatelessWidget {
  final bool isAvailable;
  // TODO: replace with real list from JobListBloc
  final List<_MockJob> jobs;

  AvailableJobsSectionWidget({
    super.key,
    required this.isAvailable,
    List<_MockJob>? jobs,
  }) : jobs =
           jobs ??
           [
             _MockJob(
               orderNumber: 'ORD-10042',
               unitType: 'per_kg',
               pickupAddress: '42 Galle Road, Colombo 03',
               distanceKm: '3.2',
               deliveryCharge: 'LKR 350.00',
             ),
             _MockJob(
               orderNumber: 'ORD-10039',
               unitType: 'per_item',
               pickupAddress: '18 Duplication Road, Kollupitiya',
               distanceKm: '1.8',
               deliveryCharge: 'LKR 250.00',
             ),
           ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Available Jobs',
              style: context.textStyleLarge?.copyWith(
                color: AppColors.text,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 8),
            if (isAvailable && jobs.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${jobs.length}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (!isAvailable)
          _OfflineNotice()
        else if (jobs.isEmpty)
          _EmptyState()
        else
          ...jobs.map(
            (job) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _AvailableJobCard(job: job),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Offline / empty states
// ─────────────────────────────────────────────────────────────────────────────

class _OfflineNotice extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.grey20,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grey30),
      ),
      child: Row(
        children: [
          const Icon(Icons.power_settings_new_rounded, color: AppColors.grey60, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'You\'re offline',
                  style: context.textStyleLarge?.copyWith(
                    color: AppColors.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Switch to Available to start receiving job offers.',
                  style: context.textStyleSmall?.copyWith(color: AppColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Column(
          children: [
            Icon(Icons.inbox_rounded, size: 48, color: AppColors.grey40),
            const SizedBox(height: 12),
            Text(
              'No jobs available right now',
              style: context.textStyleMedium?.copyWith(color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Single available job card
// ─────────────────────────────────────────────────────────────────────────────

class _AvailableJobCard extends StatelessWidget {
  final _MockJob job;

  const _AvailableJobCard({required this.job});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: AppColors.primary, width: 4)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: .07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order number + unit type pill
            Row(
              children: [
                Text(
                  job.orderNumber,
                  style: context.textStyleLarge?.copyWith(
                    color: AppColors.text,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                _UnitPill(label: job.unitType),
              ],
            ),
            const SizedBox(height: 8),

            // Pickup address
            Row(
              children: [
                Icon(Icons.location_on_rounded, size: 14, color: AppColors.primary),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    job.pickupAddress,
                    style: context.textStyleSmall?.copyWith(color: AppColors.muted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Distance + pay + button
            Row(
              children: [
                Icon(Icons.route_rounded, size: 14, color: AppColors.grey60),
                const SizedBox(width: 4),
                Text(
                  '${job.distanceKm} km',
                  style: context.textStyleSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  job.deliveryCharge,
                  style: context.textStyleSmall?.copyWith(
                    color: AppColors.green,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                _AcceptButton(
                  onTap: () {
                    // TODO: dispatch JobListBloc.AcceptJob → navigate to active job
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _UnitPill extends StatelessWidget {
  final String label;

  const _UnitPill({required this.label});

  String get _display => label.replaceAll('_', ' ').split(' ').map((w) => w.isEmpty ? '' : '${w[0].toUpperCase()}${w.substring(1)}').join(' ');

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: .10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withValues(alpha: .25)),
      ),
      child: Text(
        _display,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class _AcceptButton extends StatelessWidget {
  final VoidCallback onTap;

  const _AcceptButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: .30),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: const Text(
          'Accept job',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Placeholder model — will be replaced by real OrderEntity from BLoC
// ─────────────────────────────────────────────────────────────────────────────

class _MockJob {
  final String orderNumber;
  final String unitType;
  final String pickupAddress;
  final String distanceKm;
  final String deliveryCharge;

  const _MockJob({
    required this.orderNumber,
    required this.unitType,
    required this.pickupAddress,
    required this.distanceKm,
    required this.deliveryCharge,
  });
}
