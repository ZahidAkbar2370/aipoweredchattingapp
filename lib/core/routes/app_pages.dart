import 'package:flutter/material.dart';
import '../../screens/splash_screen.dart';
import '../../screens/register_screen.dart';
import '../../screens/home_screen.dart';
import '../../screens/chat_screen.dart';
import '../../screens/profile_screen.dart';
// import '../../screens/login_screen.dart';
// import '../../screens/home_screen.dart';
// import '../../screens/add_asset_screen.dart';
// import '../../screens/qr_scan_screen.dart';
// import '../../screens/profile_screen.dart';
// import '../../screens/scan_asset_detail.dart';
// import '../../screens/logout_screen.dart';
import 'app_routes.dart';

class AppPages {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());

      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => HomeScreen());

      case AppRoutes.chat:
        return MaterialPageRoute(builder: (_) => ChatScreen(userName: settings.arguments as String));

      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => ProfileScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route found')),
          ),
        );
    }
  }
}