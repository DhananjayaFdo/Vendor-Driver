import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:laundry_driver/src/core/constants/constants.dart';
import 'package:laundry_driver/src/core/services/services.dart';
import 'package:laundry_driver/src/features/auth/cubit/user_cubit.dart';
import 'package:laundry_driver/src/features/screens.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellKey = GlobalKey<NavigatorState>();

class AppRoutes {
  static final router = GoRouter(
    initialLocation: '/${VendorSplashScreen.route}',
    navigatorKey: _rootNavigatorKey,
    routes: [
      // ── Auth routes (no shell) ────────────────────────────────────────────
      GoRoute(
        path: '/${VendorSplashScreen.route}',
        name: VendorSplashScreen.route,
        pageBuilder: (context, state) => _fade(context, state, const VendorSplashScreen()),
      ),
      GoRoute(
        path: '/${LoginScreen.route}',
        name: LoginScreen.route,
        pageBuilder: (context, state) => _fade(context, state, const LoginScreen()),
      ),

      // ── Bottom-nav shell ──────────────────────────────────────────────────
      StatefulShellRoute.indexedStack(
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state, navigationShell) => DriverShellScreen(
          navigationShell: navigationShell,
        ),
        branches: [
          // Tab 0 — Home
          StatefulShellBranch(
            navigatorKey: _shellKey,
            routes: [
              GoRoute(
                path: '/${DriverHomeScreen.route}',
                name: DriverHomeScreen.route,
                pageBuilder: (context, state) => _fade(context, state, const DriverHomeScreen()),
              ),
            ],
          ),

          // Tab 1 — Jobs
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/${DriverJobsScreen.route}',
                name: DriverJobsScreen.route,
                pageBuilder: (context, state) => _fade(context, state, const DriverJobsScreen()),
              ),
            ],
          ),

          // Tab 2 — Wallet
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/${DriverWalletScreen.route}',
                name: DriverWalletScreen.route,
                pageBuilder: (context, state) => _fade(context, state, const DriverWalletScreen()),
              ),
            ],
          ),

          // Tab 3 — Profile
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/${DriverProfileScreen.route}',
                name: DriverProfileScreen.route,
                pageBuilder: (context, state) => _fade(context, state, const DriverProfileScreen()),
              ),
            ],
          ),
        ],
      ),
    ],
    redirect: (context, state) async {
      final storage = getIt<SecureStorageService>();
      final userCubit = getIt<UserCubit>();
      final accessToken = await storage.readData(Queries.accessToken) ?? "";
      final refreshToken = await storage.readData(Queries.refreshToken) ?? "";
      final userId = await storage.readData(Queries.userID) ?? "";

      if (accessToken.isEmpty || refreshToken.isEmpty || userId.isEmpty) {
        return '/${LoginScreen.route}';
      }

      final response = await userCubit.getUser();

      if (response) {
        return '/${DriverHomeScreen.route}';
      }

      return '/${LoginScreen.route}';
    },
  );
}

CustomTransitionPage<T> _fade<T>(
  BuildContext context,
  GoRouterState state,
  Widget child,
) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 200),
    transitionsBuilder: (_, animation, __, child) => FadeTransition(opacity: animation, child: child),
  );
}

class RoutePaths {
  static const String selectaddressFromOC = '/vendor-view/order-create/addresses-list';
}
