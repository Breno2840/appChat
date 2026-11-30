// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../profile/presentation/widgets/multiavatar_avatar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tab = 0;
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
      return matches;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF080D1B),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          reverseDuration: const Duration(milliseconds: 180),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(begin: const Offset(0, .015), end: Offset.zero).animate(animation),
              child: child,
            ),
          ),
          child: KeyedSubtree(
            key: ValueKey(_tab),
            child: [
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
                        IconButton(onPressed: () => setState(() => _tab = 2), icon: const Icon(Icons.account_circle_outlined), color: const Color(0xFFB8B9FF), iconSize: 28),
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
                      const SizedBox(height: 25),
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
              ],
            ),
            _DiscoverPage(onOpenChat: (name, seed) => context.push('/chat', extra: {'name': name, 'seed': seed, 'online': true})),
            const _ProfilePage(),
          ][_tab],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 7, 24, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _BottomItem(icon: Icons.chat_bubble_outline_rounded, selectedIcon: Icons.chat_bubble_rounded, label: 'Conversas', selected: _tab == 0, onTap: () => setState(() => _tab = 0)),
              _BottomItem(icon: Icons.people_outline_rounded, selectedIcon: Icons.people_rounded, label: 'Contatos', selected: _tab == 1, onTap: () => setState(() => _tab = 1)),
              _BottomItem(icon: Icons.person_outline_rounded, selectedIcon: Icons.person_rounded, label: 'Perfil', selected: _tab == 2, onTap: () => setState(() => _tab = 2)),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomItem extends StatelessWidget {
  const _BottomItem({required this.icon, required this.selectedIcon, required this.label, required this.selected, required this.onTap});
  final IconData icon, selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    label: label,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 190),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF25264B) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(selected ? selectedIcon : icon, size: 20, color: selected ? const Color(0xFFC4C2FF) : const Color(0xFF8995B6)),
          AnimatedSize(duration: const Duration(milliseconds: 190), curve: Curves.easeOutCubic, child: selected ? Row(children: [
            const SizedBox(width: 7),
            Text(label, style: const TextStyle(color: Color(0xFFC4C2FF), fontSize: 12, fontWeight: FontWeight.w600)),
          ]) : const SizedBox(width: 0)),
        ]),
      ),
    ),
  );
}

class _Person {
  const _Person(this.name, this.message, this.time, this.seed, this.online, this.unread);
  final String name, message, time, seed;
  final bool online;
  final int unread;
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({required this.person, required this.onTap});
  final _Person person;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 9),
    decoration: BoxDecoration(
      color: const Color(0xFF111A2D),
      borderRadius: BorderRadius.circular(19),
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(19),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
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
