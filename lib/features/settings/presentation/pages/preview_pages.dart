// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../profile/presentation/widgets/multiavatar_avatar.dart';

const _bg = Color(0xFF080D1B);
const _panel = Color(0xFF151E35);
const _muted = Color(0xFF8995B6);
const _accent = Color(0xFFAAA8FF);

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) => _ScaffoldPage(title: 'Configurações', child: ListView(padding: const EdgeInsets.all(18), children: [
    const _SectionLabel('CONTA'),
    _SettingsTile(icon: Icons.person_outline, title: 'Perfil', subtitle: 'Nome, foto e informações', onTap: () => context.push('/profile/edit')),
    _SettingsTile(icon: Icons.lock_outline, title: 'Privacidade e segurança', subtitle: 'Bloqueio, sessões e proteção', onTap: () => context.push('/settings/security')),
    _SettingsTile(icon: Icons.verified_user_outlined, title: 'Verificação de segurança', subtitle: 'Conferir códigos e dispositivos', onTap: () => context.push('/settings/verification')),
    const SizedBox(height: 18),
    const _SectionLabel('PREFERÊNCIAS'),
    _SettingsTile(icon: Icons.notifications_none, title: 'Notificações', subtitle: 'Sons, alertas e prévias', onTap: () => context.push('/settings/notifications')),
    _SettingsTile(icon: Icons.palette_outlined, title: 'Aparência', subtitle: 'Tema e personalização', onTap: () => context.push('/settings/appearance')),
    _SettingsTile(icon: Icons.language, title: 'Idioma', subtitle: 'Português (Brasil)', onTap: () => _notice(context)),
    const SizedBox(height: 18),
    const _SectionLabel('DADOS E ARMAZENAMENTO'),
    _SettingsTile(icon: Icons.storage_outlined, title: 'Armazenamento e dados', subtitle: 'Mídias, cache e uso de rede', onTap: () => context.push('/settings/storage')),
    _SettingsTile(icon: Icons.backup_outlined, title: 'Backup e restauração', subtitle: 'Opções de cópia de segurança', onTap: () => _notice(context)),
    const SizedBox(height: 18),
    const _SectionLabel('SOBRE'),
    _SettingsTile(icon: Icons.info_outline, title: 'Sobre o SecureTalk', subtitle: 'Versão e informações do aplicativo', onTap: () => context.push('/settings/about')),
    const SizedBox(height: 20),
    const Center(child: Text('SecureTalk · prévia de interface', style: TextStyle(color: _muted, fontSize: 11))),
  ]));
}


class PasswordRecoveryPage extends StatelessWidget {
  const PasswordRecoveryPage({super.key});
  @override
  Widget build(BuildContext context)=>_ScaffoldPage(title:'Recuperar acesso',child:ListView(padding:const EdgeInsets.all(24),children:[
    const SizedBox(height:30),const Center(child:Icon(Icons.mark_email_read_outlined,color:_accent,size:58)),
    const SizedBox(height:22),const Text('Vamos recuperar sua conta',textAlign:TextAlign.center,style:TextStyle(color:Colors.white,fontSize:23,fontWeight:FontWeight.w800)),
    const SizedBox(height:10),const Text('Informe o e-mail cadastrado. Quando a autenticação estiver conectada, enviaremos um link seguro.',textAlign:TextAlign.center,style:TextStyle(color:_muted,height:1.5)),
    const SizedBox(height:28),const _PreviewField(hint:'Seu endereço de e-mail',icon:Icons.alternate_email),
    const SizedBox(height:18),_PrimaryAction(label:'Enviar link de recuperação',onTap:()=>_notice(context)),
  ]));
}

class NewConversationPage extends StatelessWidget {
  const NewConversationPage({super.key});
  @override
  Widget build(BuildContext context) => _ScaffoldPage(title: 'Nova conversa', child: ListView(padding: const EdgeInsets.all(18), children: [
    const Text('Comece uma conversa', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    const Text('Encontre pessoas pelo nome de usuário ou número.', style: TextStyle(color: _muted)),
    const SizedBox(height: 22),
    const _PreviewField(hint: 'Buscar nome ou telefone', icon: Icons.search),
    const SizedBox(height: 22),
    const _SectionLabel('CONTATOS SUGERIDOS'),
    for (final p in const [('Lívia Martins','livia.martins'),('Rafael Costa','rafael.costa'),('Mariana Alves','mariana.alves'),('Pedro Henrique','pedro.henrique')])
      ListTile(leading: MultiavatarAvatar(seed:p.$2), title: Text(p.$1,style: const TextStyle(color:Colors.white)),subtitle: const Text('Sugestão demonstrativa',style:TextStyle(color:_muted,fontSize:11)),trailing: const Icon(Icons.chevron_right,color:_accent),onTap:()=>_notice(context)),
  ]));
}

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});
  @override
  Widget build(BuildContext context) => _ScaffoldPage(title: 'Editar perfil', child: ListView(padding: const EdgeInsets.all(22), children: [
    const Center(child: MultiavatarAvatar(seed:'securetalk.visitor',size:112)),
    TextButton.icon(onPressed:()=>_notice(context),icon:const Icon(Icons.photo_camera_outlined),label:const Text('Alterar avatar')),
    const SizedBox(height:20),
    const _PreviewField(hint:'Nome de exibição',icon:Icons.person_outline,initial:'Visitante'),
    const SizedBox(height:14),
    const _PreviewField(hint:'Nome de usuário',icon:Icons.alternate_email,initial:'visitante'),
    const SizedBox(height:14),
    const _PreviewField(hint:'Sobre você',icon:Icons.edit_note,initial:'Olá! Estou usando o SecureTalk.'),
    const SizedBox(height:24),
    _PrimaryAction(label:'Salvar alterações',onTap:()=>_notice(context)),
    const SizedBox(height:12),
    const Text('Edição de perfil será ativada após a configuração de contas.',textAlign:TextAlign.center,style:TextStyle(color:_muted,fontSize:11)),
  ]));
}

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});
  @override
  Widget build(BuildContext context) => _ScaffoldPage(title:'Chamadas',child:ListView(padding:const EdgeInsets.all(20),children:[
    const Text('Suas chamadas',style:TextStyle(color:Colors.white,fontSize:24,fontWeight:FontWeight.w800)),
    const SizedBox(height:8),const Text('Áudio e vídeo em um só lugar.',style:TextStyle(color:_muted)),
    const SizedBox(height:30),
    const Center(child:Icon(Icons.call_end, size:52,color:_accent)),
    const SizedBox(height:14),
    const Center(child:Text('Nenhuma chamada ainda',style:TextStyle(color:Colors.white,fontSize:16,fontWeight:FontWeight.w700))),
    const SizedBox(height:8),
    const Center(child:Text('O histórico aparecerá aqui quando as chamadas estiverem disponíveis.',textAlign:TextAlign.center,style:TextStyle(color:_muted))),
    const SizedBox(height:24),_PrimaryAction(label:'Iniciar chamada (em breve)',onTap:()=>_notice(context)),
  ]));
}

class ChatInfoPage extends StatelessWidget {
  const ChatInfoPage({super.key});
  @override
  Widget build(BuildContext context)=>_ScaffoldPage(title:'Detalhes da conversa',child:ListView(padding:const EdgeInsets.all(20),children:[
    const Center(child:MultiavatarAvatar(seed:'livia.martins',size:100)),
    const SizedBox(height:14),const Center(child:Text('Lívia Martins',style:TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.w800))),
    const Center(child:Text('Contato demonstrativo',style:TextStyle(color:_muted))),
    const SizedBox(height:28),
    const _SettingsTile(icon:Icons.photo_library_outlined,title:'Mídia, links e documentos',subtitle:'Arquivos compartilhados',onTap:null),
    const _SettingsTile(icon:Icons.notifications_none,title:'Notificações',subtitle:'Personalizar alertas',onTap:null),
    const _SettingsTile(icon:Icons.lock_outline,title:'Criptografia',subtitle:'Informações de segurança',onTap:null),
    const _SettingsTile(icon:Icons.block,title:'Bloquear contato',subtitle:'Indisponível na prévia',onTap:null),
  ]));
}

class FeaturePage extends StatelessWidget {
  const FeaturePage({super.key,required this.title,required this.subtitle,required this.icon,required this.items});
  final String title,subtitle;
  final IconData icon;
  final List<String> items;
  @override
  Widget build(BuildContext context)=>_ScaffoldPage(title:title,child:ListView(padding:const EdgeInsets.all(20),children:[
    const SizedBox(height:18),Center(child:Icon(icon,color:_accent,size:54)),const SizedBox(height:16),
    Center(child:Text(title,style:const TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.w800))),
    const SizedBox(height:8),Text(subtitle,textAlign:TextAlign.center,style:const TextStyle(color:_muted)),
    const SizedBox(height:24),
    for(final item in items) _SettingsTile(icon:Icons.tune,title:item,subtitle:'Disponível após configurar os serviços',onTap:()=>_notice(context)),
    const SizedBox(height:18),const Text('Esta tela faz parte da prévia visual. Nenhuma configuração altera uma conta real.',textAlign:TextAlign.center,style:TextStyle(color:_muted,fontSize:11)),
  ]));
}

class _ScaffoldPage extends StatelessWidget {
  const _ScaffoldPage({required this.title,required this.child});
  final String title;final Widget child;
  @override
  Widget build(BuildContext context)=>Scaffold(backgroundColor:_bg,appBar:AppBar(backgroundColor:_bg,foregroundColor:Colors.white,title:Text(title,style:const TextStyle(fontWeight:FontWeight.w700)), elevation:0),body:SafeArea(child:child));
}
class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.value);final String value;
  @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(left:8,bottom:9),child:Text(value,style:const TextStyle(color:_accent,fontSize:10,fontWeight:FontWeight.w800,letterSpacing:1.3)));
}
class _SettingsTile extends StatelessWidget {
  const _SettingsTile({required this.icon,required this.title,required this.subtitle,this.onTap});
  final IconData icon;final String title,subtitle;final VoidCallback? onTap;
  @override Widget build(BuildContext context)=>Container(margin:const EdgeInsets.only(bottom:7),decoration:BoxDecoration(color:_panel,borderRadius:BorderRadius.circular(15)),child:ListTile(onTap:onTap,leading:Icon(icon,color:_accent),title:Text(title,style:const TextStyle(color:Colors.white,fontWeight:FontWeight.w600,fontSize:13)),subtitle:Text(subtitle,style:const TextStyle(color:_muted,fontSize:11)),trailing:const Icon(Icons.chevron_right,color:_muted,size:19)));
}
class _PreviewField extends StatelessWidget {
  const _PreviewField({required this.hint,required this.icon,this.initial});
  final String hint;final IconData icon;final String? initial;
  @override Widget build(BuildContext context)=>TextFormField(initialValue:initial,style:const TextStyle(color:Colors.white),decoration:InputDecoration(prefixIcon:Icon(icon,color:_muted),hintText:hint,hintStyle:const TextStyle(color:_muted),filled:true,fillColor:_panel,border:OutlineInputBorder(borderRadius:BorderRadius.circular(14),borderSide:BorderSide.none)));
}
class _PrimaryAction extends StatelessWidget {
  const _PrimaryAction({required this.label,required this.onTap});final String label;final VoidCallback onTap;
  @override Widget build(BuildContext context)=>FilledButton(onPressed:onTap,style:FilledButton.styleFrom(backgroundColor:const Color(0xFF5B59CE),foregroundColor:Colors.white,minimumSize:const Size.fromHeight(52),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(15))),child:Text(label));
}
void _notice(BuildContext context)=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Esta função será ativada em uma próxima etapa.')));
