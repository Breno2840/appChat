// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../profile/presentation/widgets/multiavatar_avatar.dart';

const _bg = Color(0xFF080D1B);
const _panel = Color(0xFF151E35);
const _muted = Color(0xFF8995B6);
const _accent = Color(0xFFAAA8FF);

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _bg,
    appBar: AppBar(title: const Text('Configurações'), backgroundColor: _bg, foregroundColor: Colors.white),
    body: ListView(padding: const EdgeInsets.fromLTRB(18, 8, 18, 28), children: [
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: _panel, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF2A3653))),
        child: Row(children: [
          const MultiavatarAvatar(seed: 'securetalk.visitor', size: 58),
          const SizedBox(width: 14),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Visitante SecureTalk', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
            SizedBox(height: 5),
            Text('Perfil de demonstração', style: TextStyle(color: _muted, fontSize: 12)),
          ])),
          IconButton(onPressed: () => context.push('/profile/edit'), icon: const Icon(Icons.edit_outlined, color: _accent)),
        ]),
      ),
      const SizedBox(height: 24),
      const _SectionLabel('CONTA'),
      _SettingsTile(icon: Icons.person_outline, title: 'Conta e perfil', subtitle: 'Nome, foto, identificador', route: '/settings/account'),
      _SettingsTile(icon: Icons.devices_outlined, title: 'Dispositivos vinculados', subtitle: 'Sessões e novos dispositivos', route: '/settings/devices', tag: 'Em breve'),
      _SettingsTile(icon: Icons.cloud_sync_outlined, title: 'Backup e transferência', subtitle: 'Exportação e restauração', route: '/settings/backup', tag: 'Em breve'),
      const SizedBox(height: 18),
      const _SectionLabel('PRIVACIDADE E SEGURANÇA'),
      _SettingsTile(icon: Icons.lock_outline, title: 'Privacidade', subtitle: 'Bloqueio, recibos e visibilidade', route: '/settings/privacy'),
      _SettingsTile(icon: Icons.shield_outlined, title: 'Segurança e criptografia', subtitle: 'Chaves, verificação e sessões', route: '/settings/security', tag: 'Em desenvolvimento'),
      _SettingsTile(icon: Icons.block_outlined, title: 'Contatos bloqueados', subtitle: 'Gerenciar bloqueios', route: '/settings/blocked'),
      const SizedBox(height: 18),
      const _SectionLabel('PREFERÊNCIAS'),
      _SettingsTile(icon: Icons.notifications_none, title: 'Notificações', subtitle: 'Mensagens, sons e alertas', route: '/settings/notifications'),
      _SettingsTile(icon: Icons.palette_outlined, title: 'Aparência', subtitle: 'Tema, cores e tamanho do texto', route: '/settings/appearance'),
      _SettingsTile(icon: Icons.chat_bubble_outline, title: 'Conversas', subtitle: 'Mídia, Enter e organização', route: '/settings/chats'),
      _SettingsTile(icon: Icons.data_usage_outlined, title: 'Armazenamento e dados', subtitle: 'Uso de rede e espaço', route: '/settings/storage'),
      const SizedBox(height: 18),
      const _SectionLabel('SUPORTE'),
      _SettingsTile(icon: Icons.help_outline, title: 'Ajuda', subtitle: 'Perguntas frequentes e contato', route: '/settings/help'),
      _SettingsTile(icon: Icons.info_outline, title: 'Sobre o SecureTalk', subtitle: 'Versão, licenças e informações', route: '/settings/about'),
      const SizedBox(height: 18),
      Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: const Color(0xFF252548), borderRadius: BorderRadius.circular(14)), child: const Text('PRÉVIA DE DESENVOLVIMENTO\nAs opções estão sendo apresentadas para avaliação visual. Preferências e serviços ainda não são persistidos.', style: TextStyle(color: Color(0xFFC5C4FF), fontSize: 11, height: 1.5))),
    ]),
  );
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.value);
  final String value;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(left: 5, bottom: 8), child: Text(value, style: const TextStyle(color: _muted, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.3)));
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({required this.icon, required this.title, required this.subtitle, required this.route, this.tag});
  final IconData icon;
  final String title, subtitle, route;
  final String? tag;
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
    leading: Container(width: 42, height: 42, decoration: BoxDecoration(color: const Color(0xFF202947), borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: _accent, size: 21)),
    title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
    subtitle: Text(subtitle, style: const TextStyle(color: _muted, fontSize: 11)),
    trailing: Row(mainAxisSize: MainAxisSize.min, children: [if (tag != null) Text(tag!, style: const TextStyle(color: Color(0xFF9C9BC8), fontSize: 9)), const SizedBox(width: 5), const Icon(Icons.chevron_right, color: _muted)]),
    onTap: () => context.push(route),
  );
}

class SettingsDetailPage extends StatefulWidget {
  const SettingsDetailPage({super.key, required this.section});
  final String section;
  @override
  State<SettingsDetailPage> createState() => _SettingsDetailPageState();
}

class _SettingsDetailPageState extends State<SettingsDetailPage> {
  final Map<String, bool> _values = {'readReceipts': true, 'typing': true, 'preview': true, 'sound': true, 'vibration': true, 'saveMedia': false, 'wifiOnly': true, 'biometric': false, 'dark': true};
  String get _title => _sections[widget.section]?.$1 ?? 'Configuração';
  @override
  Widget build(BuildContext context) {
    final config = _sections[widget.section] ?? ('Configuração', 'Esta área será conectada quando os serviços estiverem prontos.', <(String,String,String,bool)>[]);
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(title: Text(_title), backgroundColor: _bg, foregroundColor: Colors.white),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Container(padding: const EdgeInsets.all(17), decoration: BoxDecoration(color: _panel, borderRadius: BorderRadius.circular(18)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(config.$1, style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800)),
          const SizedBox(height: 7),
          Text(config.$2, style: const TextStyle(color: _muted, fontSize: 12, height: 1.5)),
        ])),
        const SizedBox(height: 20),
        for (final item in config.$3) _buildOption(item),
        if (config.$3.isEmpty) const _ComingSoonCard(),
        const SizedBox(height: 20),
        const Text('As alterações nesta prévia são apenas visuais e temporárias.', style: TextStyle(color: _muted, fontSize: 11)),
      ]),
    );
  }

  Widget _buildOption((String,String,String,bool) item) {
    final (title, subtitle, key, enabled) = item;
    return SwitchListTile(
      value: _values[key] ?? false,
      onChanged: enabled ? (v) => setState(() => _values[key] = v) : null,
      activeThumbColor: _accent,
      contentPadding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: const TextStyle(color: _muted, fontSize: 11)),
    );
  }
}

const Map<String, (String,String,List<(String,String,String,bool)>)> _sections = {
  'account': ('Conta e perfil', 'Dados básicos da conta e identidade pública.', [('Editar nome e bio','Personalização do perfil','edit',false),('Foto e avatar','Escolher imagem ou gerar avatar','avatar',false),('Nome de usuário','Identificador único','username',false)]),
  'devices': ('Dispositivos vinculados', 'Veja onde sua conta está conectada e aprove novos dispositivos.', []),
  'backup': ('Backup e transferência', 'Planeje como proteger e transferir seu histórico.', []),
  'privacy': ('Privacidade', 'Controles de visibilidade e interação.', [('Confirmações de leitura','Mostrar quando uma mensagem foi lida','readReceipts',true),('Indicador de digitação','Mostrar quando estiver digitando','typing',true),('Prévia de notificações','Exibir conteúdo nas notificações','preview',true),('Bloqueio por biometria','Solicitar biometria ao abrir','biometric',false)]),
  'security': ('Segurança e criptografia', 'A interface de segurança está desenhada. A criptografia de ponta a ponta ainda será implementada e auditada.', [('Bloqueio biométrico','Bloquear acesso local ao aplicativo','biometric',false)]),
  'blocked': ('Contatos bloqueados', 'Contatos bloqueados aparecerão nesta lista.', []),
  'notifications': ('Notificações', 'Personalize como o aplicativo avisa sobre novas atividades.', [('Notificações de mensagens','Receber alertas de mensagens','sound',true),('Vibração','Vibrar ao receber mensagens','vibration',true),('Mostrar prévia','Exibir parte da mensagem','preview',true)]),
  'appearance': ('Aparência', 'Ajuste a identidade visual do SecureTalk.', [('Tema escuro','Usar a aparência escura','dark',true)]),
  'chats': ('Conversas', 'Preferências para a experiência de mensagens.', [('Confirmações de leitura','Mostrar recibos de leitura','readReceipts',true),('Salvar mídia na galeria','Salvar fotos e vídeos automaticamente','saveMedia',true)]),
  'storage': ('Armazenamento e dados', 'Controles de consumo e armazenamento.', [('Baixar apenas no Wi-Fi','Reservar downloads para Wi-Fi','wifiOnly',true),('Salvar mídia na galeria','Guardar mídia recebida','saveMedia',true)]),
  'help': ('Ajuda', 'Central de ajuda, perguntas frequentes e suporte serão disponibilizados nesta área.', []),
  'about': ('Sobre o SecureTalk', 'Mensagens privadas com foco em simplicidade e segurança. Versão de desenvolvimento 0.1.0.', []),
};

class _ComingSoonCard extends StatelessWidget {
  const _ComingSoonCard();
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: _panel, borderRadius: BorderRadius.circular(18)), child: const Column(children: [
    Icon(Icons.construction_outlined, color: _accent, size: 35),
    SizedBox(height: 12),
    Text('Em desenvolvimento', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
    SizedBox(height: 6),
    Text('A tela já está preparada. A função será ativada em uma etapa futura.', textAlign: TextAlign.center, style: TextStyle(color: _muted, fontSize: 12, height: 1.5)),
  ]));
}

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});
  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}
class _EditProfilePageState extends State<EditProfilePage> {
  final _name = TextEditingController(text: 'Visitante SecureTalk');
  final _bio = TextEditingController(text: 'Conheça meu perfil no SecureTalk.');
  @override
  void dispose() { _name.dispose(); _bio.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _bg,
    appBar: AppBar(title: const Text('Editar perfil'), backgroundColor: _bg, foregroundColor: Colors.white, actions: [TextButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Perfil demonstrativo: alterações não serão salvas.'))), child: const Text('Salvar'))]),
    body: ListView(padding: const EdgeInsets.all(24), children: [
      const Center(child: MultiavatarAvatar(seed: 'securetalk.visitor', size: 116)),
      Center(child: TextButton.icon(onPressed: () => _notice(context), icon: const Icon(Icons.face, color: _accent), label: const Text('Alterar avatar', style: TextStyle(color: _accent)))),
      const SizedBox(height: 20),
      _Field(controller: _name, label: 'NOME DE EXIBIÇÃO', hint: 'Como as pessoas verão você'),
      const SizedBox(height: 18),
      _Field(controller: _bio, label: 'SOBRE', hint: 'Conte um pouco sobre você', maxLines: 3),
      const SizedBox(height: 20),
      const Text('Os dados são temporários nesta demonstração.', style: TextStyle(color: _muted, fontSize: 11)),
    ]),
  );
  void _notice(BuildContext context) => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('A seleção de avatar será ativada depois.')));
}

class _Field extends StatelessWidget {
  const _Field({required this.controller, required this.label, required this.hint, this.maxLines = 1});
  final TextEditingController controller;
  final String label, hint;
  final int maxLines;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label, style: const TextStyle(color: Color(0xFFB8C1DA), fontSize: 10, letterSpacing: 1.2, fontWeight: FontWeight.w700)),
    const SizedBox(height: 8),
    TextField(controller: controller, maxLines: maxLines, style: const TextStyle(color: Colors.white, fontSize: 14), decoration: InputDecoration(hintText: hint, hintStyle: const TextStyle(color: _muted), filled: true, fillColor: _panel, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none))),
  ]);
}

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _bg,
    appBar: AppBar(title: const Text('Chamadas'), backgroundColor: _bg, foregroundColor: Colors.white),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Recentes', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
      const SizedBox(height: 15),
      for (final p in const [('Lívia Martins','Hoje, 10:32',true),('Rafael Costa','Ontem, 18:05',false),('Mariana Alves','Domingo, 14:20',true)])
        ListTile(leading: const CircleAvatar(backgroundColor: Color(0xFF252D4C), child: Icon(Icons.call, color: _accent)), title: Text(p.$1, style: const TextStyle(color: Colors.white)), subtitle: Text(p.$2, style: const TextStyle(color: _muted, fontSize: 11)), trailing: Icon(p.$3 ? Icons.call_made : Icons.call_received, color: p.$3 ? Colors.greenAccent : Colors.orangeAccent)),
      const SizedBox(height: 25),
      const _ComingSoonCard(),
    ]),
  );
}

void _notice(BuildContext context) => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Este recurso será ativado em uma próxima etapa.')));
