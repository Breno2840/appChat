import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:securetalk/app/router.dart';
import 'package:securetalk/app/secure_talk_app.dart';

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  Future<void> openLogin(WidgetTester tester) async {
    appRouter.go('/splash');
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const SecureTalkApp());
    await tester.pump(const Duration(milliseconds: 2100));
    await tester.pump();
  }

  testWidgets('exibe a splash animada e segue para o login', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const SecureTalkApp());
    expect(find.text('SecureTalk'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2100));
    await tester.pump();
    expect(find.text('Que bom\nter você aqui.'), findsOneWidget);
    expect(find.text('Entrar na minha conta'), findsOneWidget);
    expect(find.text('Google'), findsOneWidget);
  });

  testWidgets('visitante abre a home com conversas demonstrativas', (tester) async {
    await openLogin(tester);
    await tester.ensureVisible(find.text('Explorar como visitante'));
    await tester.tap(find.text('Explorar como visitante'));
    await tester.pumpAndSettle();
    expect(find.text('Mensagens'), findsOneWidget);
    expect(find.text('Lívia Martins'), findsOneWidget);
    expect(find.text('Conversas'), findsOneWidget);
  });

  testWidgets('visitante consegue abrir uma conversa local', (tester) async {
    await openLogin(tester);
    await tester.ensureVisible(find.text('Explorar como visitante'));
    await tester.tap(find.text('Explorar como visitante'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lívia Martins').first);
    await tester.pumpAndSettle();
    expect(find.text('MODO DE TESTE · mensagens ficam somente neste aparelho'), findsOneWidget);
    expect(find.text('Escreva uma mensagem...'), findsOneWidget);
  });

  testWidgets('permite navegar do login para o cadastro', (tester) async {
    await openLogin(tester);
    await tester.ensureVisible(find.text('Criar conta'));
    await tester.tap(find.text('Criar conta'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('Sua próxima\nconversa começa aqui.'), findsOneWidget);
    expect(find.text('SEU NOME'), findsOneWidget);
  });
}
