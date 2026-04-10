import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

import 'package:laundry_driver/src/features/driver/jobs/widgets/widgets.dart';

class DriverJobsScreen extends StatefulWidget {
  static const String route = 'driver-jobs';

  const DriverJobsScreen({super.key});

  @override
  State<DriverJobsScreen> createState() => _DriverJobsScreenState();
}

class _DriverJobsScreenState extends State<DriverJobsScreen> {
  int _filterIndex = 0; // 0=Active 1=Completed 2=All

  // TODO: replace with real list from JobListBloc
  final _mockJobs = const [
    _MockJobItem(
      orderNumber: 'ORD-10042',
      vendorName: 'WashCo Laundry – Borella',
      status: 'driver_confirmed',
      statusLabel: 'Active',
      statusColor: Color(0xFF0F766E),
      dateTime: 'Today, 09:14 AM',
      deliveryCharge: 'LKR 350.00',
      isActive: true,
    ),
    _MockJobItem(
      orderNumber: 'ORD-10039',
      vendorName: 'CleanFast – Nugegoda',
      status: 'delivered',
      statusLabel: 'Delivered',
      statusColor: Color(0xFF10B981),
      dateTime: 'Yesterday, 04:32 PM',
      deliveryCharge: 'LKR 250.00',
      isActive: false,
    ),
    _MockJobItem(
      orderNumber: 'ORD-10035',
      vendorName: 'WashCo Laundry – Borella',
      status: 'delivered',
      statusLabel: 'Delivered',
      statusColor: Color(0xFF10B981),
      dateTime: '9 Apr, 01:20 PM',
      deliveryCharge: 'LKR 300.00',
      isActive: false,
    ),
  ];

  List<_MockJobItem> get _filtered {
    if (_filterIndex == 0) return _mockJobs.where((j) => j.isActive).toList();
    if (_filterIndex == 1) return _mockJobs.where((j) => !j.isActive).toList();
    return _mockJobs;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Text(
                'My Jobs',
                style: context.textStyleH5?.copyWith(
                  color: AppColors.text,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.3,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // ── Filter chips ─────────────────────────────────────────────────
            JobsFilterBar(
              selectedIndex: _filterIndex,
              onChanged: (i) {
                setState(() => _filterIndex = i);
                // TODO: dispatch JobListBloc.FilterJobs
              },
            ),
            const SizedBox(height: 16),

            // ── Job list ─────────────────────────────────────────────────────
            Expanded(
              child: _filtered.isEmpty
                  ? _EmptyState(filterIndex: _filterIndex)
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                      itemCount: _filtered.length,
                      itemBuilder: (_, i) {
                        final job = _filtered[i];
                        return JobHistoryCard(
                          orderNumber: job.orderNumber,
                          vendorName: job.vendorName,
                          status: job.status,
                          statusColor: job.statusColor,
                          statusLabel: job.statusLabel,
                          dateTime: job.dateTime,
                          deliveryCharge: job.deliveryCharge,
                          onTap: () {
                            // TODO: navigate to active job screen
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Empty state
// ─────────────────────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  final int filterIndex;

  const _EmptyState({required this.filterIndex});

  @override
  Widget build(BuildContext context) {
    final labels = ['active', 'completed', ''];
    final label = labels[filterIndex];
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inbox_rounded, size: 52, color: AppColors.grey40),
          const SizedBox(height: 14),
          Text(
            label.isEmpty ? 'No jobs found' : 'No $label jobs',
            style: context.textStyleLarge?.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Placeholder model — replace with real OrderEntity from JobListBloc
// ─────────────────────────────────────────────────────────────────────────────

class _MockJobItem {
  final String orderNumber;
  final String vendorName;
  final String status;
  final String statusLabel;
  final Color statusColor;
  final String dateTime;
  final String deliveryCharge;
  final bool isActive;

  const _MockJobItem({
    required this.orderNumber,
    required this.vendorName,
    required this.status,
    required this.statusLabel,
    required this.statusColor,
    required this.dateTime,
    required this.deliveryCharge,
    required this.isActive,
  });
}
