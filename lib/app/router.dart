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
    GoRoute(path: '/calls', builder: (context, state) => const CallsPage()),
    GoRoute(path: '/chat/info', builder: (context, state) => const ChatInfoPage()),
    GoRoute(path: '/settings', builder: (context, state) => const SettingsPage()),
    GoRoute(path: '/settings/security', builder: (context, state) => const FeaturePage(
      title: 'Privacidade e segurança', subtitle: 'Controles para proteger sua conta e suas conversas.',
      icon: Icons.shield_outlined, items: ['Bloqueio do aplicativo', 'Dispositivos conectados', 'Contatos bloqueados', 'Privacidade de perfil', 'Sessões ativas'],
    )),
    GoRoute(path: '/settings/verification', builder: (context, state) => const FeaturePage(
      title: 'Verificação de segurança', subtitle: 'Confirme a identidade dos contatos e dispositivos.',
      icon: Icons.verified_user_outlined, items: ['Código de segurança', 'Verificar por QR Code', 'Chaves de identidade', 'Dispositivos autorizados'],
    )),
    GoRoute(path: '/settings/notifications', builder: (context, state) => const FeaturePage(
      title: 'Notificações', subtitle: 'Personalize como o SecureTalk avisa você.',
      icon: Icons.notifications_outlined, items: ['Notificações de mensagens', 'Som de mensagem', 'Vibração', 'Prévia de conteúdo', 'Notificações de chamadas'],
    )),
    GoRoute(path: '/settings/appearance', builder: (context, state) => const FeaturePage(
      title: 'Aparência', subtitle: 'Escolha como o aplicativo aparece no seu dispositivo.',
      icon: Icons.palette_outlined, items: ['Tema escuro', 'Tema claro', 'Usar tema do sistema', 'Cor de destaque', 'Tamanho do texto'],
    )),
    GoRoute(path: '/settings/storage', builder: (context, state) => const FeaturePage(
      title: 'Armazenamento e dados', subtitle: 'Gerencie mídias, cache e uso de rede.',
      icon: Icons.storage_outlined, items: ['Uso de armazenamento', 'Download automático de mídia', 'Qualidade de envio', 'Uso de dados móveis', 'Limpar cache'],
    )),
    GoRoute(path: '/settings/about', builder: (context, state) => const FeaturePage(
      title: 'Sobre o SecureTalk', subtitle: 'Aplicativo de mensagens com foco em privacidade.',
      icon: Icons.info_outline, items: ['Versão 0.1.0 · Desenvolvimento', 'Licenças de código aberto', 'Política de privacidade (em elaboração)', 'Termos de uso (em elaboração)'],
    )),
  ],
);
