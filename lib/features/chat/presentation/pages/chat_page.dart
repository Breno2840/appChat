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
  final _messages = <String>['Esta é uma conversa de demonstração. Nenhuma mensagem será enviada pela internet.'];
  @override
  void dispose() { _controller.dispose(); super.dispose(); }
  void _send() {
    final value = _controller.text.trim();
    if (value.isEmpty) return;
    setState(() { _messages.add(value); _controller.clear(); });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFF080D1B),
    appBar: AppBar(
      backgroundColor: const Color(0xFF10182B),
      leading: IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.arrow_back, color: Colors.white)),
      titleSpacing: 0,
      title: Row(children: [
        MultiavatarAvatar(seed: widget.seed, size: 39),
        const SizedBox(width: 11),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.name, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
          Text(widget.online ? 'Online · demonstração' : 'Demonstração', style: const TextStyle(color: Color(0xFF8995B6), fontSize: 10)),
        ]),
      ]),
      actions: [
        IconButton(onPressed: () => context.push('/chat/info'), icon: const Icon(Icons.info_outline, color: Color(0xFFB8B9FF)), tooltip: 'Detalhes da conversa'),
      ],
    ),
    body: Column(children: [
      Container(width: double.infinity, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9), color: const Color(0xFF252548), child: const Text('MODO DE TESTE · mensagens ficam somente neste aparelho', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFFC5C4FF), fontSize: 10))),
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(16), itemCount: _messages.length, itemBuilder: (context, i) {
        final mine = i > 0;
        return Align(alignment: mine ? Alignment.centerRight : Alignment.centerLeft, child: Container(
          constraints: const BoxConstraints(maxWidth: 290),
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(color: mine ? const Color(0xFF4E4BB0) : const Color(0xFF19243B), borderRadius: BorderRadius.circular(16)),
          child: Text(_messages[i], style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.4)),
        ));
      })),
      SafeArea(top: false, child: Padding(padding: const EdgeInsets.fromLTRB(12, 8, 12, 12), child: Row(children: [
        Expanded(child: TextField(controller: _controller, onSubmitted: (_) => _send(), style: const TextStyle(color: Colors.white, fontSize: 13), decoration: InputDecoration(hintText: 'Escreva uma mensagem...', hintStyle: const TextStyle(color: Color(0xFF7783A3)), filled: true, fillColor: const Color(0xFF19243B), border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none), contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12)))),
        const SizedBox(width: 9),
        IconButton(onPressed: _send, style: IconButton.styleFrom(backgroundColor: const Color(0xFF6662DE), foregroundColor: Colors.white), icon: const Icon(Icons.send_rounded)),
      ]))),
    ]),
  );
}
