import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'app_routes.dart';


class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const _PlaceholderScreen(title: 'Splash'),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const _PlaceholderScreen(title: 'Login'),
      ),
      GoRoute(
        path: AppRoutes.register,
        name: 'register',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Register'),
      ),
      GoRoute(
        path: AppRoutes.createProfile,
        name: 'create-profile',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Create Child Profile'),
      ),
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) => const _PlaceholderScreen(title: 'Home'),
      ),
      GoRoute(
        path: AppRoutes.letterRecognition,
        name: 'letter-recognition',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Letter Recognition'),
      ),
      GoRoute(
        path: AppRoutes.letterTracing,
        name: 'letter-tracing',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Letter Tracing'),
      ),
      GoRoute(
        path: AppRoutes.matchingGame,
        name: 'matching-game',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Matching Game'),
      ),
      GoRoute(
        path: AppRoutes.wordBuilding,
        name: 'word-building',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Word Building'),
      ),
      GoRoute(
        path: AppRoutes.wordCards,
        name: 'word-cards',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Word Cards'),
      ),
      GoRoute(
        path: AppRoutes.rewards,
        name: 'rewards',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Rewards'),
      ),
      GoRoute(
        path: AppRoutes.parentDashboard,
        name: 'parent-dashboard',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Parent Dashboard'),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
}

// Placeholder
class _PlaceholderScreen extends StatelessWidget {
  final String title;
  const _PlaceholderScreen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
