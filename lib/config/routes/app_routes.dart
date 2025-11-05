import 'package:flutter/material.dart';

import 'package:task_app/presentation/screens/home/home_screen.dart';
import 'package:task_app/presentation/screens/order_success/order_success_screen.dart';
import 'package:task_app/presentation/screens/splach/splach_screen.dart';

class Routes {
  static const String initialRoute = '/';
  static const String splach = '/splach';
  static const String login = '/login';
  static const String onBoarding = '/onBoarding';
  static const String signUp = '/signUp';
  static const String home = '/home';
  static const String bookingScreen = '/bookingScreen';
  static const String servicesScreen = '/servicesScreen';
  static const String orderScreen = '/orderScreen';
  static const String orderSuccess = '/orderSuccess';
}

class AppRoutes {
  static Route? onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case Routes.splach:
        return MaterialPageRoute(builder: (context) => const SplachScreen());

      case Routes.home:
        return MaterialPageRoute(builder: (context) => const HomeScreen());

      case Routes.orderSuccess:
        return MaterialPageRoute(
          builder: (context) => const OrderSuccessScreen(),
        );
    }
    return null;
  }
}
