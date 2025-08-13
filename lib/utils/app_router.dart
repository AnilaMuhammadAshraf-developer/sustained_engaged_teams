import 'package:flutter/material.dart';
import 'package:sustained_engaged_teams/screens/auth/login.dart';
import 'package:sustained_engaged_teams/screens/auth/splash.dart';
import 'package:sustained_engaged_teams/utils/app_route_name.dart';

String route = "";

class AppRouter {
  static Route onGenerateRoute(RouteSettings routeSettings) {
    route = routeSettings.name ?? "";
    return MaterialPageRoute(
      settings: routeSettings,
      builder: (BuildContext context) {
        switch (routeSettings.name) {
          // Splash Screen
          case AppRouteName.SPLASH_SCREEN_ROUTE:
            return const SplashScreen();

          // login
          case AppRouteName.LOGIN_SCREEN_ROUTE:
            return const LoginScreen();

          default:
            return Container();
        }
      },
    );
  }
}
