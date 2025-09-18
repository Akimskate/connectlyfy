import 'package:connectlify/presentation/routes/route_name.dart';
import 'package:connectlify/presentation/screens/chat/chat_screen.dart';
import 'package:connectlify/presentation/screens/login/login_screen.dart';
import 'package:connectlify/presentation/screens/settings/settings_screen.dart';
import 'package:connectlify/presentation/screens/splash/splash_screen.dart';
import 'package:go_router/go_router.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: RouteName.splash, name: RouteName.splash, builder: (context, state) => SplashScreen()),
    GoRoute(path: RouteName.login, name: RouteName.login, builder: (context, state) => LoginScreen()),
    GoRoute(path: RouteName.chat, name: RouteName.chat, builder: (context, state) => ChatScreen()),
    GoRoute(path: RouteName.settings, name: RouteName.settings, builder: (context, state) => SettingsScreen()),
  ],
);
