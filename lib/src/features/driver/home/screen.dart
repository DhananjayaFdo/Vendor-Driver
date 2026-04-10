import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';
import 'package:laundry_driver/src/core/widgets/widgets.dart';
import 'package:laundry_driver/src/features/driver/home/widgets/widgets.dart';

class DriverHomeScreen extends StatefulWidget {
  static const String route = 'driver-home';

  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  // TODO: wire to DriverStatusBloc
  String _status = 'available'; // available | on_job | offline

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            // ── Gradient header ─────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: MainHeaderView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DriverHeaderWidget(
                        fullName: 'Kamal Perera', // TODO: from UserCubit
                        vehiclePlate: 'CAR-2345', // TODO: from DriverProfileBloc
                        status: _status,
                      ),
                      const SizedBox(height: 18),
                      EarningsSummaryWidget(
                        todayEarnings: 'LKR 2,450.00', // TODO: from DriverWalletBloc
                        todayTrips: '6',
                        rating: 4.8,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Status toggle ────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Availability',
                      style: context.textStyleLarge?.copyWith(
                        color: AppColors.text,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    StatusToggleWidget(
                      current: _status,
                      onChanged: (newStatus) {
                        setState(() => _status = newStatus);
                        // TODO: dispatch DriverStatusBloc.SetStatus
                      },
                    ),
                  ],
                ),
              ),
            ),

            // ── Available jobs section ────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
                child: AvailableJobsSectionWidget(
                  isAvailable: _status == 'available',
                  // TODO: list data from JobListBloc
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }
}
