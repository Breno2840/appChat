// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../profile/presentation/widgets/multiavatar_avatar.dart';
import '../../../settings/presentation/pages/preview_pages.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tab = 0;
  String _filter = 'Todas';
  String _query = '';

  static const _people = [
    _Person('Lívia Martins', 'Oi! Como você está?', 'Agora', 'livia.martins', true, 2),
    _Person('Rafael Costa', 'Te mandei aquele arquivo.', '10:42', 'rafael.costa', false, 0),
    _Person('Mariana Alves', 'Vamos combinar mais tarde 😊', 'Ontem', 'mariana.alves', true, 0),
    _Person('Pedro Henrique', 'Valeu pela ajuda!', 'Ontem', 'pedro.henrique', false, 0),
    _Person('Ana Clara', 'Áudio', 'Dom', 'ana.clara', true, 0),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _people.where((p) {
      final matches = p.name.toLowerCase().contains(_query.toLowerCase());
      final category = _filter == 'Todas' || (_filter == 'Não lidas' && p.unread > 0) || (_filter == 'Favoritas' && p.online);
      return matches && category;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF080D1B),
      body: SafeArea(
        child: IndexedStack(
          index: _tab,
          children: [
            CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(22, 20, 22, 12),
                  sliver: SliverToBoxAdapter(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Text('SecureTalk', style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w800, letterSpacing: -.8)),
                          const SizedBox(height: 5),
                          Text('Suas conversas, em um só lugar', style: TextStyle(color: Colors.white.withValues(alpha: .55), fontSize: 13)),
                        ])),
                        IconButton(onPressed: () => setState(() => _tab = 3), icon: const Icon(Icons.account_circle_outlined), color: const Color(0xFFB8B9FF), iconSize: 28),
                        const SizedBox(width: 5),
                        IconButton(onPressed: () => context.push('/new-chat'), icon: const Icon(Icons.edit_square), color: const Color(0xFFB8B9FF), iconSize: 23),
                      ]),
                      const SizedBox(height: 22),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(color: const Color(0xFF151E35), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF283451))),
                        child: TextField(
                          onChanged: (v) => setState(() => _query = v),
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                          decoration: const InputDecoration(border: InputBorder.none, hintText: 'Buscar conversas', hintStyle: TextStyle(color: Color(0xFF7783A3)), icon: Icon(Icons.search, color: Color(0xFF8995B6))),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(children: [
                        _FilterChip(label: 'Todas', selected: _filter == 'Todas', onTap: () => setState(() => _filter = 'Todas')),
                        const SizedBox(width: 8),
                        _FilterChip(label: 'Não lidas', selected: _filter == 'Não lidas', onTap: () => setState(() => _filter = 'Não lidas')),
                        const SizedBox(width: 8),
                        _FilterChip(label: 'Favoritas', selected: _filter == 'Favoritas', onTap: () => setState(() => _filter = 'Favoritas')),
                      ]),
                      const SizedBox(height: 26),
                      Row(children: [
                        const Text('Mensagens', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700)),
                        const Spacer(),
                        Text('${_people.length} conversas', style: const TextStyle(color: Color(0xFF7783A3), fontSize: 12)),
                      ]),
                      const SizedBox(height: 14),
                    ]),
                  ),
                ),
                if (filtered.isEmpty)
                  const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.all(30), child: Center(child: Text('Nenhuma conversa encontrada', style: TextStyle(color: Color(0xFF8995B6))))))
                else
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    sliver: SliverList(delegate: SliverChildBuilderDelegate((context, i) {
                      final p = filtered[i];
                      return _ConversationTile(person: p, onTap: () => context.push('/chat', extra: {'name': p.name, 'seed': p.seed, 'online': p.online}));
                    }, childCount: filtered.length)),
                  ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(22, 22, 22, 30),
                  sliver: SliverToBoxAdapter(child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: const Color(0xFF151E35), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFF293653))),
                    child: Row(children: [
                      const Icon(Icons.shield_moon_outlined, color: Color(0xFF6BD6CD), size: 24),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                        Text('Privacidade em construção', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                        SizedBox(height: 4),
                        Text('Esta é uma prévia local. As mensagens ainda não são enviadas.', style: TextStyle(color: Color(0xFF8995B6), fontSize: 11, height: 1.4)),
                      ])),
                    ]),
                  )),
                ),
              ],
            ),
            CallsPage(),
            _DiscoverPage(onOpenChat: (name, seed) => context.push('/chat', extra: {'name': name, 'seed': seed, 'online': true})),
            const _ProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(color: Color(0xFF10182B), border: Border(top: BorderSide(color: Color(0xFF26324D)))),
        child: NavigationBar(
          backgroundColor: const Color(0xFF10182B),
          indicatorColor: const Color(0xFF343568),
          selectedIndex: _tab,
          onDestinationSelected: (v) => setState(() => _tab = v),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Conversas'),
            NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people), label: 'Contatos'),
            NavigationDestination(icon: Icon(Icons.call_outlined), selectedIcon: Icon(Icons.call), label: 'Chamadas'),
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Perfil'),
          ],
        ),
      ),
    );
  }

  void _showNotice(BuildContext context) => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('A criação de conversas será conectada ao serviço de mensagens.')));
}

class _Person {
  const _Person(this.name, this.message, this.time, this.seed, this.online, this.unread);
  final String name, message, time, seed;
  final bool online;
  final int unread;
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(30),
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
      decoration: BoxDecoration(color: selected ? const Color(0xFF5554C9) : const Color(0xFF151E35), borderRadius: BorderRadius.circular(30), border: Border.all(color: selected ? const Color(0xFF7774F2) : const Color(0xFF2A3653))),
      child: Text(label, style: TextStyle(color: selected ? Colors.white : const Color(0xFF9AA5C4), fontSize: 12, fontWeight: FontWeight.w600)),
    ),
  );
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({required this.person, required this.onTap});
  final _Person person;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 5),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(17),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(children: [
          Stack(children: [
            MultiavatarAvatar(seed: person.seed, size: 54),
            if (person.online) Positioned(right: 0, bottom: 1, child: Container(width: 12, height: 12, decoration: BoxDecoration(color: const Color(0xFF43D5AE), shape: BoxShape.circle, border: Border.all(color: const Color(0xFF080D1B), width: 2)))),
          ]),
          const SizedBox(width: 13),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(person.name, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(person.message, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF8995B6), fontSize: 12)),
          ])),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(person.time, style: const TextStyle(color: Color(0xFF7783A3), fontSize: 10)),
            const SizedBox(height: 8),
            if (person.unread > 0) Container(width: 19, height: 19, alignment: Alignment.center, decoration: const BoxDecoration(color: Color(0xFF6966E9), shape: BoxShape.circle), child: Text('${person.unread}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700))),
          ]),
        ]),
      ),
    ),
  );
}

class _DiscoverPage extends StatelessWidget {
  const _DiscoverPage({required this.onOpenChat});
  final void Function(String, String) onOpenChat;
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(22), children: [
    const SizedBox(height: 12),
    const Text('Contatos', style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w800)),
    const SizedBox(height: 7),
    const Text('Pessoas para começar uma conversa', style: TextStyle(color: Color(0xFF8995B6), fontSize: 13)),
    const SizedBox(height: 25),
    for (final p in const [('Lívia Martins','livia.martins'),('Rafael Costa','rafael.costa'),('Mariana Alves','mariana.alves'),('Pedro Henrique','pedro.henrique'),('Ana Clara','ana.clara')])
      ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 5),
        leading: MultiavatarAvatar(seed: p.$2, size: 48),
        title: Text(p.$1, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        subtitle: const Text('Conta demonstrativa', style: TextStyle(color: Color(0xFF8995B6), fontSize: 11)),
        trailing: IconButton(onPressed: () => onOpenChat(p.$1, p.$2), icon: const Icon(Icons.chat_bubble_outline, color: Color(0xFFAAA8FF))),
        onTap: () => onOpenChat(p.$1, p.$2),
      ),
  ]);
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(24), children: [
    const SizedBox(height: 25),
    const Center(child: MultiavatarAvatar(seed: 'securetalk.visitor', size: 112)),
    const SizedBox(height: 18),
    const Center(child: Text('Visitante SecureTalk', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800))),
    const SizedBox(height: 7),
    const Center(child: Text('Perfil temporário de demonstração', style: TextStyle(color: Color(0xFF8995B6), fontSize: 12))),
    const SizedBox(height: 30),
    const _ProfileOption(icon: Icons.badge_outlined, title: 'Nome de exibição', value: 'Visitante'),
    const _ProfileOption(icon: Icons.face_retouching_natural, title: 'Avatar', value: 'Gerado pelo Multiavatar'),
    const _ProfileOption(icon: Icons.lock_outline, title: 'Privacidade', value: 'Configurações em desenvolvimento'),
    const _ProfileOption(icon: Icons.info_outline, title: 'Sobre o SecureTalk', value: 'Versão de desenvolvimento'),
    const SizedBox(height: 18),
    _ProfileOption(icon: Icons.settings_outlined, title: 'Configurações', value: 'Preferências e segurança', onTap: () => context.push('/settings')),
  ]);
}

class _ProfileOption extends StatelessWidget {
  const _ProfileOption({required this.icon, required this.title, required this.value, this.onTap});
  final IconData icon;
  final String title, value;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => ListTile(
    onTap: onTap,
    contentPadding: const EdgeInsets.symmetric(vertical: 6),
    leading: Icon(icon, color: const Color(0xFFAAA8FF)),
    title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
    subtitle: Text(value, style: const TextStyle(color: Color(0xFF8995B6), fontSize: 11)),
  );
}
