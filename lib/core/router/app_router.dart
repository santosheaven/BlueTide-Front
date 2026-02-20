import 'package:bluetide/features/auth/presentation/pages/login_page.dart';
import 'package:bluetide/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Named route paths.
abstract final class RoutePaths {
  static const String login = '/login';
  static const String register = '/register';
  static const String dashboard = '/';
  static const String properties = '/properties';
  static const String propertyDetail = '/properties/:id';
  static const String companies = '/companies';
  static const String inventory = '/inventory';
  static const String inventoryDetail = '/inventory/:id';
  static const String maintenance = '/maintenance';
  static const String services = '/services';
  static const String invoices = '/invoices';
  static const String notifications = '/notifications';
}

/// Creates the application [GoRouter].
///
/// [isAuthenticated] is a [ValueNotifier] that the auth bloc will update
/// whenever the authentication state changes, triggering router redirects.
GoRouter createRouter(ValueNotifier<bool> isAuthenticated) {
  return GoRouter(
    refreshListenable: isAuthenticated,
    initialLocation: RoutePaths.dashboard,
    redirect: (context, state) {
      final loggedIn = isAuthenticated.value;
      final isLoggingIn = state.matchedLocation == RoutePaths.login ||
          state.matchedLocation == RoutePaths.register;

      // Not authenticated → force login.
      if (!loggedIn && !isLoggingIn) return RoutePaths.login;

      // Already authenticated but on login page → go to dashboard.
      if (loggedIn && isLoggingIn) return RoutePaths.dashboard;

      return null; // no redirect
    },
    routes: [
      GoRoute(
        path: RoutePaths.login,
        name: 'login',
        builder: (_, __) => const LoginPage(),
      ),
      GoRoute(
        path: RoutePaths.dashboard,
        name: 'dashboard',
        builder: (_, __) => const DashboardPage(),
      ),
      // Routes will be expanded in Phases 2-4.
    ],
  );
}
