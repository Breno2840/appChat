// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../profile/presentation/widgets/multiavatar_avatar.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key, required this.name, required this.seed, required this.online});
  final String name, seed;
  final bool online;
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  final _messages = <String>['Esta é uma conversa de demonstração. Nenhuma mensagem será enviada pela internet.'];

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send() {
    final value = _controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      _messages.add(value);
      _controller.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(_scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 220), curve: Curves.easeOutCubic);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.arrow_back_rounded)),
        titleSpacing: 0,
        title: Row(children: [
          MultiavatarAvatar(seed: widget.seed, size: 40),
          const SizedBox(width: 11),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(widget.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            Text(widget.online ? 'Online · demonstração' : 'Demonstração', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant)),
          ])),
        ]),
        actions: [
          IconButton(onPressed: () => context.push('/chat/info'), icon: const Icon(Icons.info_outline_rounded), tooltip: 'Detalhes'),
        ],
      ),
      body: Column(children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.fromLTRB(16, 4, 16, 10),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(color: colors.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
          child: Row(children: [
            Icon(Icons.info_outline_rounded, size: 18, color: colors.primary),
            const SizedBox(width: 9),
            Expanded(child: Text('Modo de demonstração. As mensagens ficam neste aparelho.', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant))),
          ]),
        ),
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
            itemCount: _messages.length,
            itemBuilder: (context, index) {
              final mine = index > 0;
              return Align(
                alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * .78),
                  margin: const EdgeInsets.only(bottom: 9),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: mine ? colors.primaryContainer : colors.surfaceContainerHigh,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(23),
                      topRight: const Radius.circular(23),
                      bottomLeft: Radius.circular(mine ? 23 : 7),
                      bottomRight: Radius.circular(mine ? 7 : 23),
                    ),
                  ),
                  child: Text(_messages[index], style: TextStyle(color: mine ? colors.onPrimaryContainer : colors.onSurface, height: 1.4)),
                ),
              );
            },
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: Row(children: [
              Expanded(child: TextField(
                controller: _controller,
                onSubmitted: (_) => _send(),
                textCapitalization: TextCapitalization.sentences,
                minLines: 1,
                maxLines: 5,
                decoration: const InputDecoration(hintText: 'Mensagem segura...', prefixIcon: Icon(Icons.add_rounded)),
              )),
              const SizedBox(width: 9),
              IconButton.filled(
                onPressed: _send,
                style: IconButton.styleFrom(backgroundColor: colors.primary, foregroundColor: colors.onPrimary, fixedSize: const Size(52, 52)),
                icon: const Icon(Icons.arrow_upward_rounded),
                tooltip: 'Enviar mensagem de demonstração',
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}
