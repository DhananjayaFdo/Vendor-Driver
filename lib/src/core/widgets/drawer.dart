import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/services/services.dart';
import 'package:laundry_driver/src/core/widgets/widgets.dart';
import 'package:laundry_driver/src/features/auth/cubit/user_cubit.dart';
import 'package:laundry_driver/src/features/entities.dart';

// ── Drawer item model ────────────────────────────────────────────────────────
class DrawerItem {
  final String emoji;
  final String label;
  final String subtitle;
  final Color iconBg;
  final String? badgeText;
  final Color? badgeColor;
  final VoidCallback? onTap;

  const DrawerItem({
    required this.emoji,
    required this.label,
    required this.subtitle,
    required this.iconBg,
    this.badgeText,
    this.badgeColor,
    this.onTap,
  });
}

// ── Main Drawer Widget ───────────────────────────────────────────────────────
class WashDrawer extends StatefulWidget {
  final String currentRoute;
  final ValueChanged<String>? onNavigate;
  final VoidCallback? onLogout;

  const WashDrawer({
    super.key,
    this.currentRoute = 'home',
    this.onNavigate,
    this.onLogout,
  });

  @override
  State<WashDrawer> createState() => _WashDrawerState();
}

class _WashDrawerState extends State<WashDrawer> with SingleTickerProviderStateMixin {
  final userCubit = getIt<UserCubit>();

  late String _activeRoute;
  late AnimationController _ctrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _activeRoute = widget.currentRoute;
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(-0.05, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _navigate(String route, VoidCallback? onTap) {
    setState(() => _activeRoute = route);
    Navigator.of(context).pop();
    onTap?.call();
    widget.onNavigate?.call(route);
  }

  @override
  Widget build(BuildContext context) {
    // final isSubscribed = subscriptionBloc.state.activeSubscription != null;

    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: Drawer(
          width: MediaQuery.of(context).size.width * 0.8,
          backgroundColor: AppColors.surface,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.horizontal(right: Radius.circular(28)),
          ),
          child: Column(
            children: [
              // ── Header ────────────────────────────────────────────────
              BlocBuilder<UserCubit, UserEntity?>(
                bloc: userCubit,
                builder: (context, state) {
                  return _DrawerHeader(
                    userName: state?.fullName ?? "",
                    userEmail: state?.phoneNumber ?? "",
                    loyaltyPoints: 0,
                  );
                },
              ),

              // ── Nav items ─────────────────────────────────────────────
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                  children: [
                    _DrawerNavItem(
                      emoji: "🏠",
                      label: "Home",
                      subtitle: "Dashboard overview",
                      iconBg: AppColors.primaryLight.withValues(alpha: .14),
                      isActive: _activeRoute == 'home',
                      onTap: () => _navigate('home', null),
                    ),

                    // _DrawerNavItem(
                    //   emoji: "🎛️",
                    //   label: "Services",
                    //   subtitle: "Manage your services",
                    //   iconBg: AppColors.red.withValues(alpha: .14),
                    //   isActive: _activeRoute == ServicesListScreen.route,
                    //   badgeColor: AppColors.red,
                    //   onTap: () => _navigate(
                    //     ServicesListScreen.route,
                    //     () => context.pushNamed(ServicesListScreen.route),
                    //   ),
                    // ),

                    // _DrawerNavItem(
                    //   emoji: "📋",
                    //   label: "Orders",
                    //   subtitle: "Track your orders",
                    //   iconBg: AppColors.indigoLight.withValues(alpha: .14),
                    //   isActive: _activeRoute == OrderListScreen.route,
                    //   badgeColor: AppColors.red,
                    //   onTap: () => _navigate(
                    //     OrderListScreen.route,
                    //     () => context.pushNamed(OrderListScreen.route),
                    //   ),
                    // ),

                    // _DrawerNavItem(
                    //   emoji: "💎",
                    //   label: "Subscription",
                    //   subtitle: "Manage your subscription",
                    //   iconBg: AppColors.indigoLight.withValues(alpha: .14),
                    //   isActive: _activeRoute == SubscriptionViewScreen.route,
                    //   onTap: () => _navigate(
                    //     SubscriptionViewScreen.route,
                    //     () => context.pushNamed(SubscriptionViewScreen.route),
                    //   ),
                    // ),
                    // _DrawerNavItem(
                    //   emoji: "💳",
                    //   label: "Payment Methods",
                    //   subtitle: "Manage your payment methods",
                    //   iconBg: const Color(0xFFF48FB1).withValues(alpha: .2),
                    //   isActive: _activeRoute == PaymentListScreen.route,
                    //   onTap: () => _navigate(
                    //     PaymentListScreen.route,
                    //     () => context.pushNamed(PaymentListScreen.route),
                    //   ),
                    // ),

                    // _DrawerNavItem(
                    //   emoji: "🔔",
                    //   label: "Notifications",
                    //   subtitle: "Alerts & updates",
                    //   iconBg: AppColors.orange.withValues(alpha: .14),
                    //   isActive: _activeRoute == NotificationsScreen.route,
                    //   badgeText: 5 > 0 ? "${5}" : null,
                    //   badgeColor: AppColors.orange,
                    //   onTap: () => _navigate(
                    //     NotificationsScreen.route,
                    //     () => context.pushNamed(NotificationsScreen.route),
                    //   ),
                    // ),

                    // // _DrawerNavItem(
                    // //   emoji: "👤",
                    // //   label: "My Profile",
                    // //   subtitle: "Edit your details",
                    // //   iconBg: const Color(0xFFAB47BC).withValues(alpha: .14),
                    // //   isActive: _activeRoute == ProfileScreen.route,
                    // //   onTap: () => _navigate(
                    // //     ProfileScreen.route,
                    // //     () => context.pushNamed(ProfileScreen.route),
                    // //   ),
                    // // ),
                    // const _NavDivider(),
                    // _GroupLabel(label: "More"),

                    // _DrawerNavItem(
                    //   emoji: "⚙️",
                    //   label: "Settings",
                    //   subtitle: "App preferences",
                    //   iconBg: Colors.black.withValues(alpha: .1),
                    //   isActive: _activeRoute == SettingsScreen.route,
                    //   onTap: () => _navigate(
                    //     SettingsScreen.route,
                    //     () => context.pushNamed(SettingsScreen.route),
                    //   ),
                    // ),
                    // _DrawerNavItem(
                    //   emoji: "❓",
                    //   label: "Help & Support",
                    //   subtitle: "FAQs & live chat",
                    //   iconBg: AppColors.green.withValues(alpha: .14),
                    //   isActive: _activeRoute == HelpAndSupportScreen.route,
                    //   onTap: () => _navigate(
                    //     HelpAndSupportScreen.route,
                    //     () => context.pushNamed(HelpAndSupportScreen.route),
                    //   ),
                    // ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),

              // ── Footer ────────────────────────────────────────────────
              _DrawerFooter(onLogout: widget.onLogout),
            ],
          ),
        ),
      ),
    );
  }

  // String _formatPoints(int pts) => pts >= 1000 ? "${(pts / 1000).toStringAsFixed(1)}k" : "$pts";
}

// ─────────────────────────────────────────────────────────────────────────────
// Drawer Header
// ─────────────────────────────────────────────────────────────────────────────
class _DrawerHeader extends StatelessWidget {
  final String userName;
  final String userEmail;
  final int loyaltyPoints;

  const _DrawerHeader({
    required this.userName,
    required this.userEmail,
    required this.loyaltyPoints,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Gradient background
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
          padding: EdgeInsets.fromLTRB(20, MediaQuery.of(context).padding.top + 24, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar
              Stack(
                clipBehavior: Clip.none,
                children: [
                  MainIconBtn(
                    size: 64,
                    emoji: "🧑",
                  ),

                  Positioned(
                    bottom: -4,
                    right: -4,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.green,
                        border: Border.all(color: Colors.white.withValues(alpha: .6), width: 2),
                      ),
                      child: const Center(
                        child: Text(
                          "✓",
                          style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w900),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Name
              Text(
                userName,
                style: const TextStyle(
                  fontFamily: 'Syne',
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),

              if (userEmail.isNotEmpty) ...[
                const SizedBox(height: 3),
                Text(
                  userEmail,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: .7),
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: 14),

              // Loyalty pill
              // Container(
              //   padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              //   decoration: BoxDecoration(
              //     color: Colors.white.withValues(alpha: .2),
              //     borderRadius: BorderRadius.circular(20),
              //     border: Border.all(color: Colors.white.withValues(alpha: .4), width: 1.5),
              //   ),
              //   child: Row(
              //     mainAxisSize: MainAxisSize.min,
              //     children: [
              //       const Text("⭐", style: TextStyle(fontSize: 14)),
              //       const SizedBox(width: 7),
              //       Text(
              //         "Loyalty Points: ",
              //         style: TextStyle(
              //           fontSize: 12,
              //           fontWeight: FontWeight.w800,
              //           color: Colors.white.withValues(alpha: .9),
              //         ),
              //       ),
              //       Text(
              //         "${loyaltyPoints.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => ',')} pts",
              //         style: const TextStyle(
              //           fontSize: 13,
              //           fontWeight: FontWeight.w900,
              //           color: Color(0xFFFFF176),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),

        // Decorative rings
        Positioned(
          top: -60,
          right: -60,
          child: _Ring(size: 200, opacity: .15),
        ),
        Positioned(
          top: -24,
          right: -16,
          child: _Ring(size: 130, opacity: .2),
        ),
      ],
    );
  }
}

class _Ring extends StatelessWidget {
  final double size;
  final double opacity;
  const _Ring({required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white.withValues(alpha: opacity), width: 1.5),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Drawer Nav Item
// ─────────────────────────────────────────────────────────────────────────────
class _DrawerNavItem extends StatelessWidget {
  final String emoji;
  final String label;
  final String subtitle;
  final Color iconBg;
  final bool isActive;
  final String? badgeText;
  final Color? badgeColor;
  final VoidCallback? onTap;

  const _DrawerNavItem({
    required this.emoji,
    required this.label,
    required this.subtitle,
    required this.iconBg,
    this.isActive = false,
    this.badgeText,
    this.badgeColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryLight.withValues(alpha: .1) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isActive ? AppColors.primaryLight.withValues(alpha: .2) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            // Icon
            AnimatedScale(
              scale: isActive ? 1.06 : 1.0,
              duration: const Duration(milliseconds: 200),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(emoji, style: const TextStyle(fontSize: 18)),
                ),
              ),
            ),
            const SizedBox(width: 13),

            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isActive ? FontWeight.w800 : FontWeight.w700,
                      color: isActive ? AppColors.primaryLight : AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),

            // Badge or arrow
            if (badgeText != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: badgeColor ?? AppColors.primaryDark,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badgeText!,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              )
            else
              Icon(Icons.chevron_right_rounded, color: AppColors.muted, size: 18),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Drawer Footer
// ─────────────────────────────────────────────────────────────────────────────
class _DrawerFooter extends StatelessWidget {
  final VoidCallback? onLogout;
  const _DrawerFooter({this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(14, 14, 14, MediaQuery.of(context).padding.bottom + 14),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border, width: 1)),
        color: AppColors.surface,
      ),
      child: Column(
        children: [
          // Logout button
          GestureDetector(
            onTap: () {
              // getIt<SecureStorageService>().deleteAllData();
              // SnackBarAlerts.showSuccess(context, "Logged out successfully");
              // context.goNamed(LoginScreen.route);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF5F5),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFFFE0E0), width: 1.5),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.red.withValues(alpha: .1),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Center(
                      child: Text("🚪", style: TextStyle(fontSize: 18)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    "Sign Out",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.red,
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.chevron_right_rounded, color: AppColors.red, size: 18),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Version
          const Text(
            "WashWave v1.0.0  •  Made with 🫧",
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.muted,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Small helpers
// ─────────────────────────────────────────────────────────────────────────────

class _GroupLabel extends StatelessWidget {
  final String label;
  const _GroupLabel({required this.label});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(10, 10, 10, 5),
    child: Text(
      label.toUpperCase(),
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.2,
        color: AppColors.muted,
      ),
    ),
  );
}

class _NavDivider extends StatelessWidget {
  const _NavDivider();

  @override
  Widget build(BuildContext context) => const Divider(
    height: 20,
    thickness: 1,
    color: AppColors.border,
    indent: 10,
    endIndent: 10,
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// USAGE — Scaffold integration
// ─────────────────────────────────────────────────────────────────────────────
//
// Scaffold(
//   drawer: WashDrawer(
//     currentRoute: 'home',
//     onNavigate: (route) {
//       // handle navigation e.g. context.goNamed(route)
//     },
//     onLogout: () {
//       // handle logout
//     },
//   ),
//   appBar: AppBar(
//     backgroundColor: AppColors.primary,
//     leading: Builder(
//       builder: (ctx) => IconButton(
//         icon: const Icon(Icons.menu_rounded, color: Colors.white),
//         onPressed: () => Scaffold.of(ctx).openDrawer(),
//       ),
//     ),
//   ),
//   body: ...,
// )
