import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:musaned_control_pannel/screens/feature_flags_screen.dart';
import 'package:musaned_control_pannel/screens/dashboard_screen.dart';
import 'package:musaned_control_pannel/screens/push_notifications_screen.dart';
import 'package:musaned_control_pannel/screens/screen_flags_screen.dart';

void main() {
  runApp(const ProviderScope(child: ControlPanelApp()));
}

class ControlPanelApp extends StatelessWidget {
  const ControlPanelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Musaned Control Panel',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), useMaterial3: true),
      routerConfig: _router,
    );
  }
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const DashboardScreen()),
    GoRoute(path: '/feature-flags', builder: (context, state) => const FeatureFlagsScreen()),
    GoRoute(path: '/push-notifications', builder: (context, state) => const PushNotificationsScreen()),
    GoRoute(path: '/screen-flags', builder: (context, state) => const ScreenFlagsScreen()),
  ],
);
