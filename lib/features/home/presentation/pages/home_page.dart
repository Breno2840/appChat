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
  String _query = '';
  String _filter = 'Todas';

  static const _people = [
    _Person('Lívia Martins', 'Oi! Como você está?', 'Agora', 'livia.martins', true, 2, true),
    _Person('Rafael Costa', 'Te mandei aquele arquivo.', '10:42', 'rafael.costa', false, 0, false),
    _Person('Mariana Alves', 'Vamos combinar mais tarde 😊', 'Ontem', 'mariana.alves', true, 0, true),
    _Person('Pedro Henrique', 'Valeu pela ajuda!', 'Ontem', 'pedro.henrique', false, 0, false),
    _Person('Ana Clara', 'Áudio', 'Dom', 'ana.clara', true, 0, true),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final people = _people.where((p) {
      final matchesQuery = p.name.toLowerCase().contains(_query.toLowerCase());
      final matchesFilter = _filter == 'Todas' || (_filter == 'Não lidas' ? p.unread > 0 : p.favorite);
      return matchesQuery && matchesFilter;
    }).toList();

    final pages = <Widget>[
      _conversations(context, colors, people),
      _status(context, colors),
      const SettingsPage(),
    ];

    return Scaffold(
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 240),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(begin: const Offset(0, .012), end: Offset.zero).animate(animation),
              child: child,
            ),
          ),
          child: KeyedSubtree(key: ValueKey(_tab), child: pages[_tab]),
        ),
      ),
      floatingActionButton: _tab == 0
          ? FloatingActionButton(
              onPressed: () => context.push('/new-chat'),
              tooltip: 'Nova conversa',
              child: const Icon(Icons.edit_rounded),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline_rounded), selectedIcon: Icon(Icons.chat_bubble_rounded), label: 'Conversas'),
          NavigationDestination(icon: Icon(Icons.circle_outlined), selectedIcon: Icon(Icons.circle_rounded), label: 'Status'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings_rounded), label: 'Configurações'),
        ],
      ),
    );
  }

  Widget _conversations(BuildContext context, ColorScheme colors, List<_Person> people) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 12),
          sliver: SliverToBoxAdapter(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(child: Text('SecureTalk', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -.7))),
                IconButton(onPressed: () => context.push('/profile/edit'), icon: const Icon(Icons.account_circle_outlined), tooltip: 'Perfil'),
              ]),
              const SizedBox(height: 5),
              Text('Suas conversas, com tranquilidade.', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
              const SizedBox(height: 20),
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  hintText: 'Buscar conversas',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: 18),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(children: [
                  for (final filter in const ['Todas', 'Não lidas', 'Favoritos'])
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(filter),
                        selected: _filter == filter,
                        onSelected: (_) => setState(() => _filter = filter),
                      ),
                    ),
                ]),
              ),
              const SizedBox(height: 18),
              Text('Mensagens', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
            ]),
          ),
        ),
        if (people.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text('Nenhuma conversa encontrada', style: TextStyle(color: colors.onSurfaceVariant))),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final person = people[index];
                return _ConversationTile(
                  person: person,
                  onTap: () => context.push('/chat', extra: {'name': person.name, 'seed': person.seed, 'online': person.online}),
                );
              }, childCount: people.length),
            ),
          ),
      ],
    );
  }

  Widget _status(BuildContext context, ColorScheme colors) => ListView(
    padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
    children: [
      Text('Status', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w600)),
      const SizedBox(height: 6),
      Text('Compartilhe pequenos momentos.', style: TextStyle(color: colors.onSurfaceVariant)),
      const SizedBox(height: 28),
      Center(child: Icon(Icons.auto_awesome_outlined, size: 54, color: colors.primary)),
      const SizedBox(height: 14),
      Text('Os status estarão disponíveis em breve.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 6),
      Text('Esta área é apenas uma prévia; ainda não publica conteúdo.', textAlign: TextAlign.center, style: TextStyle(color: colors.onSurfaceVariant)),
    ],
  );
}

class _Person {
  const _Person(this.name, this.message, this.time, this.seed, this.online, this.unread, this.favorite);
  final String name, message, time, seed;
  final bool online, favorite;
  final int unread;
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({required this.person, required this.onTap});
  final _Person person;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
          child: Row(children: [
            Stack(children: [
              MultiavatarAvatar(seed: person.seed, size: 52),
              if (person.online)
                Positioned(right: 0, bottom: 1, child: Container(
                  width: 12, height: 12,
                  decoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle, border: Border.all(color: colors.surface, width: 2)),
                )),
            ]),
            const SizedBox(width: 13),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(person.name, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 5),
              Text(person.message, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
            ])),
            const SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(person.time, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant)),
              const SizedBox(height: 7),
              if (person.unread > 0)
                Container(
                  constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(20)),
                  child: Text('${person.unread}', style: TextStyle(color: colors.onPrimary, fontSize: 11, fontWeight: FontWeight.w600)),
                ),
            ]),
          ]),
        ),
      ),
    );
  }
}
