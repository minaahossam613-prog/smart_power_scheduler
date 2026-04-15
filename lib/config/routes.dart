import 'package:flutter/material.dart';
import '../../features/timer/presentation/pages/home_page.dart';

/// Application routes configuration
class AppRoutes {
  AppRoutes._();

  static const String home = '/';

  /// Generate routes for the app
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomePage(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const HomePage(),
          settings: settings,
        );
    }
  }
}
