// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../profile/presentation/widgets/multiavatar_avatar.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _sound = true;
  bool _vibration = true;
  bool _preview = true;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 32),
      children: [
        Text('Configurações', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Text('Do seu jeito, sem complicação.', style: TextStyle(color: colors.onSurfaceVariant)),
        const SizedBox(height: 24),
        Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () => context.push('/profile/edit'),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(children: [
                const MultiavatarAvatar(seed: 'securetalk.visitor', size: 54),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Visitante SecureTalk', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text('Editar perfil', style: TextStyle(color: colors.onSurfaceVariant)),
                ])),
                const Icon(Icons.chevron_right_rounded),
              ]),
            ),
          ),
        ),
        const SizedBox(height: 26),
        const _SectionTitle('Aparência'),
        ValueListenableBuilder<ThemeMode>(
          valueListenable: AppThemeController.mode,
          builder: (context, mode, _) => Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Tema', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                SegmentedButton<ThemeMode>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: ThemeMode.system, label: Text('Sistema'), icon: Icon(Icons.brightness_auto_outlined)),
                    ButtonSegment(value: ThemeMode.light, label: Text('Claro'), icon: Icon(Icons.light_mode_outlined)),
                    ButtonSegment(value: ThemeMode.dark, label: Text('Escuro'), icon: Icon(Icons.dark_mode_outlined)),
                  ],
                  selected: {mode},
                  onSelectionChanged: (value) => AppThemeController.mode.value = value.first,
                ),
              ]),
            ),
          ),
        ),
        ValueListenableBuilder<bool>(
          valueListenable: AppThemeController.dynamicColors,
          builder: (context, enabled, _) => SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 4),
            value: enabled,
            onChanged: (value) => AppThemeController.dynamicColors.value = value,
            title: const Text('Cores dinâmicas'),
            subtitle: const Text('Usar as cores do papel de parede, quando disponíveis'),
          ),
        ),
        const SizedBox(height: 18),
        const _SectionTitle('Notificações'),
        Card(child: Column(children: [
          SwitchListTile(value: _sound, onChanged: (v) => setState(() => _sound = v), title: const Text('Som'), subtitle: const Text('Preferência de demonstração')),
          SwitchListTile(value: _vibration, onChanged: (v) => setState(() => _vibration = v), title: const Text('Vibração'), subtitle: const Text('Preferência de demonstração')),
          SwitchListTile(value: _preview, onChanged: (v) => setState(() => _preview = v), title: const Text('Prévia das mensagens'), subtitle: const Text('Preferência de demonstração')),
        ])),
        const SizedBox(height: 18),
        const _SectionTitle('Privacidade'),
        const Card(child: Column(children: [
          _InfoTile(icon: Icons.lock_outline_rounded, title: 'Segurança', subtitle: 'Será ativada com a integração de contas'),
          _InfoTile(icon: Icons.backup_outlined, title: 'Backup', subtitle: 'Ainda não configurado'),
          _InfoTile(icon: Icons.devices_outlined, title: 'Dispositivos conectados', subtitle: 'Disponível após a implementação das sessões'),
          _InfoTile(icon: Icons.block_outlined, title: 'Contatos bloqueados', subtitle: 'Gerenciamento ainda não disponível'),
        ])),
        const SizedBox(height: 18),
        const _SectionTitle('Armazenamento e aplicativo'),
        Card(child: Column(children: const [
          _InfoTile(icon: Icons.storage_outlined, title: 'Armazenamento', subtitle: 'Gerenciamento de mídia em desenvolvimento'),
          _InfoTile(icon: Icons.language_outlined, title: 'Idioma', subtitle: 'Português'),
          _InfoTile(icon: Icons.info_outline_rounded, title: 'Sobre o SecureTalk', subtitle: 'Versão de desenvolvimento'),
        ])),
        const SizedBox(height: 18),
        Center(child: Text('Algumas preferências são apenas locais nesta versão.', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant))),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);
  final String title;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 4, bottom: 10),
    child: Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w700)),
  );
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title, subtitle;
  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
    title: Text(title),
    subtitle: Text(subtitle),
    trailing: const Icon(Icons.chevron_right_rounded),
    onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Este recurso ainda está em desenvolvimento.'))),
  );
}

class PasswordRecoveryPage extends StatelessWidget {
  const PasswordRecoveryPage({super.key});
  @override
  Widget build(BuildContext context) => const _SimplePage(title: 'Recuperar acesso', child: _NoticePage(icon: Icons.mark_email_read_outlined, title: 'Recuperação de acesso', message: 'A recuperação estará disponível quando o serviço de autenticação estiver conectado.'));
}

class NewConversationPage extends StatelessWidget {
  const NewConversationPage({super.key});
  @override
  Widget build(BuildContext context) => _SimplePage(title: 'Nova conversa', child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('Quem você quer chamar?', style: Theme.of(context).textTheme.titleLarge),
    const SizedBox(height: 8),
    const Text('Contatos de demonstração'),
    const SizedBox(height: 16),
    const _SearchField(),
    const SizedBox(height: 12),
    for (final p in const [('Lívia Martins','livia.martins'),('Rafael Costa','rafael.costa'),('Mariana Alves','mariana.alves'),('Pedro Henrique','pedro.henrique')])
      ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 3),
        leading: MultiavatarAvatar(seed: p.$2, size: 48),
        title: Text(p.$1),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => context.push('/chat', extra: {'name': p.$1, 'seed': p.$2, 'online': true}),
      ),
  ]));
}

class _SearchField extends StatelessWidget {
  const _SearchField();
  @override
  Widget build(BuildContext context) => const TextField(decoration: InputDecoration(hintText: 'Buscar contato', prefixIcon: Icon(Icons.search_rounded)));
}

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});
  @override
  Widget build(BuildContext context) => _SimplePage(title: 'Editar perfil', child: ListView(padding: const EdgeInsets.all(22), children: [
    const Center(child: MultiavatarAvatar(seed: 'securetalk.visitor', size: 96)),
    const SizedBox(height: 24),
    const TextField(decoration: InputDecoration(labelText: 'Nome', hintText: 'Seu nome')),
    const SizedBox(height: 12),
    const TextField(decoration: InputDecoration(labelText: 'Nome de usuário', hintText: 'Seu usuário')),
    const SizedBox(height: 12),
    const TextField(decoration: InputDecoration(labelText: 'Sobre', hintText: 'Conte um pouco sobre você')),
    const SizedBox(height: 18),
    Text('A edição ainda não é salva em uma conta.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
  ]));
}

class ChatInfoPage extends StatelessWidget {
  const ChatInfoPage({super.key});
  @override
  Widget build(BuildContext context) => _SimplePage(title: 'Detalhes da conversa', child: ListView(padding: const EdgeInsets.all(22), children: [
    const SizedBox(height: 12),
    const Center(child: MultiavatarAvatar(seed: 'livia.martins', size: 88)),
    const SizedBox(height: 14),
    Text('Lívia Martins', textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge),
    const SizedBox(height: 5),
    Text('Contato de demonstração', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
    const SizedBox(height: 22),
    const _InfoTile(icon: Icons.photo_library_outlined, title: 'Mídia compartilhada', subtitle: 'Ainda sem conteúdo'),
    const _InfoTile(icon: Icons.notifications_none_rounded, title: 'Notificações', subtitle: 'Preferências locais'),
    const _InfoTile(icon: Icons.lock_outline_rounded, title: 'Privacidade', subtitle: 'Criptografia ainda não integrada'),
  ]));
}

class _NoticePage extends StatelessWidget {
  const _NoticePage({required this.icon, required this.title, required this.message});
  final IconData icon;
  final String title, message;
  @override
  Widget build(BuildContext context) => Center(child: Padding(
    padding: const EdgeInsets.all(28),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 52, color: Theme.of(context).colorScheme.primary),
      const SizedBox(height: 18),
      Text(title, style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
      const SizedBox(height: 9),
      Text(message, style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center),
    ]),
  ));
}

class _SimplePage extends StatelessWidget {
  const _SimplePage({required this.title, required this.child});
  final String title;
  final Widget child;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: SafeArea(child: child),
  );
}
