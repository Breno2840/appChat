import 'package:flutter_test/flutter_test.dart';
import 'package:securetalk/app/secure_talk_app.dart';

void main() {
  testWidgets('exibe a identidade inicial do SecureTalk', (tester) async {
    await tester.pumpWidget(const SecureTalkApp());

    expect(find.text('SecureTalk'), findsOneWidget);
    expect(find.text('Sua comunicação, com mais cuidado.'), findsOneWidget);
  });
}
