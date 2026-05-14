import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:retail_pos/core/providers/core_providers.dart';
import 'package:retail_pos/features/auth/presentation/registration_screen.dart';
import 'package:retail_pos/features/auth/presentation/verification_screen.dart';
import 'package:retail_pos/features/home/presentation/home_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final currentUser = ref.watch(currentUserProvider);

  return GoRouter(
    initialLocation: '/register',
    redirect: (BuildContext context, GoRouterState state) {
      final isLoggedIn = currentUser != null;
      final isAuthRoute =
          state.matchedLocation == '/register' ||
          state.matchedLocation == '/verify';

      if (!isLoggedIn && !isAuthRoute) return '/register';
      if (isLoggedIn && isAuthRoute) return '/home';
      return null;
    },
    routes: [
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegistrationScreen(),
      ),
      GoRoute(
        path: '/verify',
        builder: (context, state) {
          final extra = state.extra as Map<String, String>? ?? {};
          return VerificationScreen(
            phone: extra['phone'] ?? '',
            name: extra['name'] ?? '',
          );
        },
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
});
