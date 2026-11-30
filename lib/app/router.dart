// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/register_page.dart';
import '../features/auth/presentation/pages/splash_page.dart';
import '../features/chat/presentation/pages/chat_page.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/settings/presentation/pages/preview_pages.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/', redirect: (context, state) => '/splash'),
    GoRoute(path: '/splash', builder: (context, state) => const SplashPage()),
    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(path: '/register', builder: (context, state) => const RegisterPage()),
    GoRoute(path: '/recover', builder: (context, state) => const PasswordRecoveryPage()),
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
    GoRoute(path: '/new-chat', builder: (context, state) => const NewConversationPage()),
    GoRoute(path: '/profile/edit', builder: (context, state) => const EditProfilePage()),
    GoRoute(path: '/chat/info', builder: (context, state) => const ChatInfoPage()),
    GoRoute(path: '/settings', builder: (context, state) => const SettingsPage()),
  ],
);
