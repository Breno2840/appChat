// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/auth_visuals.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(leading: IconButton(onPressed: () => context.go('/login'), icon: const Icon(Icons.arrow_back_rounded))),
      body: SafeArea(child: Center(child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 10, 24, 30),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: AuthEntrance(child: Form(
            key: _formKey,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const AuthBrand(),
              const SizedBox(height: 38),
              const AuthEyebrow(label: 'Comece por aqui'),
              const SizedBox(height: 13),
              Text('Crie sua conta.', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 9),
              Text('Um espaço mais tranquilo para suas conversas.', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant)),
              const SizedBox(height: 28),
              TextFormField(controller: _name, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'Nome', hintText: 'Como podemos chamar você?', prefixIcon: Icon(Icons.person_outline_rounded)), validator: (v) => (v == null || v.trim().isEmpty) ? 'Informe seu nome.' : null),
              const SizedBox(height: 16),
              TextFormField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'E-mail', hintText: 'voce@exemplo.com', prefixIcon: Icon(Icons.alternate_email_rounded)), validator: (v) => (v == null || !v.contains('@')) ? 'Informe um e-mail válido.' : null),
              const SizedBox(height: 16),
              TextFormField(controller: _password, obscureText: _hidePassword, decoration: InputDecoration(labelText: 'Senha', hintText: 'Crie uma senha', prefixIcon: const Icon(Icons.lock_outline_rounded), suffixIcon: IconButton(onPressed: () => setState(() => _hidePassword = !_hidePassword), icon: Icon(_hidePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined))), validator: (v) => (v == null || v.length < 8) ? 'Use pelo menos 8 caracteres.' : null),
              const SizedBox(height: 22),
              FilledButton(onPressed: () {
                if (!_formKey.currentState!.validate()) return;
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('O cadastro será ativado quando o serviço de autenticação estiver conectado.')));
              }, child: const Text('Criar conta')),
              const SizedBox(height: 18),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('Já tem uma conta? ', style: TextStyle(color: colors.onSurfaceVariant)),
                TextButton(onPressed: () => context.go('/login'), child: const Text('Entrar')),
              ]),
            ]),
          )),
        ),
      ))),
    );
  }
}
