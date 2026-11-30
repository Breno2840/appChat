// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../profile/presentation/widgets/multiavatar_avatar.dart';

const _bg = Color(0xFF080D1B);
const _panel = Color(0xFF151E35);
const _muted = Color(0xFF8995B6);
const _accent = Color(0xFFAAA8FF);

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _messagePreview = true;
  bool _sound = true;
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _bg,
    appBar: AppBar(backgroundColor: _bg, foregroundColor: Colors.white, title: const Text('Configurações', style: TextStyle(fontWeight: FontWeight.w700)), elevation: 0),
    body: ListView(padding: const EdgeInsets.fromLTRB(20, 12, 20, 30), children: [
      InkWell(
        onTap: () => context.push('/profile/edit'),
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: _panel, borderRadius: BorderRadius.circular(18)),
          child: const Row(children: [
            MultiavatarAvatar(seed: 'securetalk.visitor', size: 52),
            SizedBox(width: 13),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Visitante SecureTalk', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
              SizedBox(height: 4),
              Text('Editar perfil', style: TextStyle(color: _muted, fontSize: 12)),
            ])),
            Icon(Icons.chevron_right, color: _muted),
          ]),
        ),
      ),
      const SizedBox(height: 26),
      const _Heading('Mensagens'),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        value: _sound,
        onChanged: (v) => setState(() => _sound = v),
        activeThumbColor: _accent,
        title: const Text('Som das mensagens', style: TextStyle(color: Colors.white, fontSize: 14)),
        subtitle: const Text('Tocar som ao receber mensagens', style: TextStyle(color: _muted, fontSize: 11)),
      ),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        value: _messagePreview,
        onChanged: (v) => setState(() => _messagePreview = v),
        activeThumbColor: _accent,
        title: const Text('Mostrar prévia', style: TextStyle(color: Colors.white, fontSize: 14)),
        subtitle: const Text('Exibir o conteúdo nas notificações', style: TextStyle(color: _muted, fontSize: 11)),
      ),
      const SizedBox(height: 18),
      const _Heading('Privacidade'),
      const _SimpleTile(icon: Icons.lock_outline, title: 'Privacidade e segurança', subtitle: 'Proteção da sua conta', enabled: false),
      const SizedBox(height: 8),
      const _Heading('Aplicativo'),
      const _SimpleTile(icon: Icons.palette_outlined, title: 'Aparência', subtitle: 'Tema escuro', enabled: false),
      const _SimpleTile(icon: Icons.info_outline, title: 'Sobre o SecureTalk', subtitle: 'Versão de desenvolvimento', enabled: false),
      const SizedBox(height: 22),
      const Center(child: Text('Prévia do aplicativo · configurações salvas apenas nesta tela', style: TextStyle(color: _muted, fontSize: 10))),
    ]),
  );
}

class _Heading extends StatelessWidget {
  const _Heading(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(label, style: const TextStyle(color: _accent, fontSize: 13, fontWeight: FontWeight.w700)),
  );
}

class _SimpleTile extends StatelessWidget {
  const _SimpleTile({required this.icon, required this.title, required this.subtitle, required this.enabled});
  final IconData icon;
  final String title, subtitle;
  final bool enabled;
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: _accent),
    title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
    subtitle: Text(subtitle, style: const TextStyle(color: _muted, fontSize: 11)),
    trailing: Icon(enabled ? Icons.chevron_right : Icons.lock_outline, color: _muted, size: 18),
    onTap: enabled ? () {} : null,
  );
}

class PasswordRecoveryPage extends StatelessWidget {
  const PasswordRecoveryPage({super.key});
  @override
  Widget build(BuildContext context) => _SimplePage(title: 'Recuperar acesso', child: ListView(padding: const EdgeInsets.all(24), children: [
    const SizedBox(height: 30),
    const Icon(Icons.mark_email_read_outlined, color: _accent, size: 52),
    const SizedBox(height: 20),
    const Text('Esqueceu sua senha?', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
    const SizedBox(height: 10),
    const Text('A recuperação de conta estará disponível quando o cadastro estiver conectado.', textAlign: TextAlign.center, style: TextStyle(color: _muted, height: 1.5)),
  ]));
}

class NewConversationPage extends StatelessWidget {
  const NewConversationPage({super.key});
  @override
  Widget build(BuildContext context) => _SimplePage(title: 'Nova conversa', child: ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Quem você quer chamar?', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
    const SizedBox(height: 8),
    const Text('Encontre alguém pelo nome.', style: TextStyle(color: _muted)),
    const SizedBox(height: 18),
    const _SearchField(),
    const SizedBox(height: 18),
    for (final p in const [('Lívia Martins','livia.martins'),('Rafael Costa','rafael.costa'),('Mariana Alves','mariana.alves'),('Pedro Henrique','pedro.henrique')])
      ListTile(
        contentPadding: EdgeInsets.zero,
        leading: MultiavatarAvatar(seed: p.$2, size: 46),
        title: Text(p.$1, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(Icons.chevron_right, color: _muted),
        onTap: () => context.push('/chat', extra: {'name': p.$1, 'seed': p.$2, 'online': true}),
      ),
  ]));
}

class _SearchField extends StatelessWidget {
  const _SearchField();
  @override
  Widget build(BuildContext context) => TextField(
    style: const TextStyle(color: Colors.white),
    decoration: InputDecoration(
      hintText: 'Buscar contato',
      hintStyle: const TextStyle(color: _muted),
      prefixIcon: const Icon(Icons.search, color: _muted),
      filled: true,
      fillColor: _panel,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
    ),
  );
}

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});
  @override
  Widget build(BuildContext context) => _SimplePage(title: 'Editar perfil', child: ListView(padding: const EdgeInsets.all(22), children: [
    const Center(child: MultiavatarAvatar(seed: 'securetalk.visitor', size: 96)),
    const SizedBox(height: 24),
    const _ProfileField(label: 'Nome', value: 'Visitante'),
    const SizedBox(height: 12),
    const _ProfileField(label: 'Nome de usuário', value: 'visitante'),
    const SizedBox(height: 12),
    const _ProfileField(label: 'Sobre', value: 'Olá! Estou usando o SecureTalk.'),
    const SizedBox(height: 20),
    const Text('A edição será ativada quando as contas estiverem prontas.', textAlign: TextAlign.center, style: TextStyle(color: _muted, fontSize: 11)),
  ]));
}

class _ProfileField extends StatelessWidget {
  const _ProfileField({required this.label, required this.value});
  final String label, value;
  @override
  Widget build(BuildContext context) => TextFormField(
    initialValue: value,
    style: const TextStyle(color: Colors.white),
    decoration: InputDecoration(labelText: label, labelStyle: const TextStyle(color: _muted), filled: true, fillColor: _panel, border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide.none)),
  );
}


class ChatInfoPage extends StatelessWidget {
  const ChatInfoPage({super.key});
  @override
  Widget build(BuildContext context) => _SimplePage(title: 'Detalhes', child: ListView(padding: const EdgeInsets.all(22), children: [
    const SizedBox(height: 12),
    const Center(child: MultiavatarAvatar(seed: 'livia.martins', size: 88)),
    const SizedBox(height: 14),
    const Center(child: Text('Lívia Martins', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700))),
    const Center(child: Text('Contato de demonstração', style: TextStyle(color: _muted, fontSize: 12))),
    const SizedBox(height: 26),
    const ListTile(leading: Icon(Icons.photo_library_outlined, color: _accent), title: Text('Mídia compartilhada', style: TextStyle(color: Colors.white))),
    const ListTile(leading: Icon(Icons.notifications_none, color: _accent), title: Text('Notificações', style: TextStyle(color: Colors.white))),
    const ListTile(leading: Icon(Icons.lock_outline, color: _accent), title: Text('Privacidade', style: TextStyle(color: Colors.white))),
  ]));
}

class _SimplePage extends StatelessWidget {
  const _SimplePage({required this.title, required this.child});
  final String title;
  final Widget child;
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _bg,
    appBar: AppBar(backgroundColor: _bg, foregroundColor: Colors.white, title: Text(title), elevation: 0),
    body: SafeArea(child: child),
  );
}
