import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';
import 'package:laundry_driver/src/core/services/services.dart';
import 'package:laundry_driver/src/features/auth/screens/login/screen.dart';
import 'package:laundry_driver/src/features/driver/profile/widgets/widgets.dart';

class DriverProfileScreen extends StatelessWidget {
  static const String route = 'driver-profile';

  const DriverProfileScreen({super.key});

  void _logout(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Log out', style: TextStyle(fontWeight: FontWeight.w800)),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Cancel', style: TextStyle(color: AppColors.muted)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              'Log out',
              style: TextStyle(color: AppColors.red, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      // Clear tokens from secure storage
      final storage = getIt<SecureStorageService>();
      await storage.deleteAllData();
      if (context.mounted) context.goNamed(LoginScreen.route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            // ── Header ──────────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Text(
                  'Profile',
                  style: context.textStyleH5?.copyWith(
                    color: AppColors.text,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.3,
                  ),
                ),
              ),
            ),

            // ── Profile header card ─────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: ProfileHeaderCard(
                  fullName: 'Kamal Perera', // TODO: from UserCubit
                  phoneNumber: '+94 77 123 4567', // TODO: from UserCubit
                ),
              ),
            ),

            // ── Vehicle info ────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                child: VehicleInfoCard(
                  vehicleType: 'Motorcycle', // TODO: from DriverProfileBloc
                  vehiclePlate: 'CAR-2345',
                  licenseNumber: 'LIC-789XYZ',
                ),
              ),
            ),

            // ── Stats card ──────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                child: DriverStatsCard(
                  totalDeliveries: '142', // TODO: from DriverProfileBloc
                  rating: 4.8,
                  memberSince: 'Jan 2024',
                ),
              ),
            ),

            // ── Logout button ────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                child: GestureDetector(
                  onTap: () => _logout(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.red.withValues(alpha: .40), width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: .04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.logout_rounded, size: 18, color: AppColors.red),
                        const SizedBox(width: 8),
                        Text(
                          'Log out',
                          style: context.textStyleMedium?.copyWith(
                            color: AppColors.red,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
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
