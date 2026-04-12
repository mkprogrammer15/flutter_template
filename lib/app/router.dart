import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../presentation/game_mode_screen.dart';
import '../presentation/game_screen.dart';
// import 'package:get_it/get_it.dart';
// import '../core/analytics_service.dart';
import '../presentation/home_screen.dart';
import '../presentation/settings_screen.dart';

class AppRouter {
  final navigatorKey = GlobalKey<NavigatorState>();
  static String currentRoute = '';
  String initialRouteFromNotification = '/';

  // Analytics kann später aktiviert werden
  // bool isSubPagePath(RouteMatchList routeMatchList) {
  //   currentRoute = routeMatchList.fullPath;
  //   GetIt.I.get<AnalyticsService>().logAnalyticsCurrentScreen(screenName: currentRoute);
  //   return false;
  // }

  GoRouter router() => GoRouter(
        // observers: [AnalyticsRouteObserver()], // Analytics später aktivieren
        debugLogDiagnostics: true,
        navigatorKey: navigatorKey,
        initialLocation: initialRouteFromNotification,
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/game-mode',
            builder: (context, state) => const GameModeScreen(),
          ),
          GoRoute(
            path: '/game',
            builder: (context, state) => const GameScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      );
}

// Analytics kann später aktiviert werden
// class AnalyticsRouteObserver extends NavigatorObserver {
//   @override
//   Future<void> didPush(Route<dynamic> route, Route<dynamic>? previousRoute) async {
//     final analyticsService = GetIt.I.get<AnalyticsService>();
//     final screenName = route.settings.name ?? 'unknown';
//     await analyticsService.logAnalyticsCurrentScreen(
//       screenName: screenName,
//     );
//   }
// }
