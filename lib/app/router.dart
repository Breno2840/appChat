import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/register_page.dart';
import '../features/auth/presentation/pages/splash_page.dart';
import '../features/chat/presentation/pages/chat_page.dart';
import '../features/home/presentation/pages/home_page.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/', redirect: (context, state) => '/splash'),
    GoRoute(path: '/splash', builder: (context, state) => const SplashPage()),
    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(path: '/register', builder: (context, state) => const RegisterPage()),
    GoRoute(
      path: '/home',
      redirect: (context, state) => kDebugMode ? null : '/login',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/chat',
      redirect: (context, state) => kDebugMode ? null : '/login',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>? ?? const {};
        return ChatPage(
          name: data['name'] as String? ?? 'Contato',
          seed: data['seed'] as String? ?? 'securetalk.contact',
          online: data['online'] as bool? ?? false,
        );
      },
    ),
  ],
);
