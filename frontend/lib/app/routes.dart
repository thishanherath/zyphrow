import 'package:flutter/material.dart';

import '../features/auth/login_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/splash/splash_screen.dart';
import 'route_names.dart';

class AppRoutes {
  AppRoutes._();

  static Map<String, WidgetBuilder> get routes {
    return {
      RouteNames.splash: (_) => const SplashScreen(),
      RouteNames.login: (_) => const LoginScreen(),
      RouteNames.dashboard: (_) => const DashboardScreen(),
    };
  }
}
