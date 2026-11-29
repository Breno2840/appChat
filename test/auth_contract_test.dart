import 'package:flutter_test/flutter_test.dart';
import 'package:securetalk/features/auth/data/repositories/unconfigured_auth_repository.dart';

void main() {
  const repository = UnconfiguredAuthRepository();

  test('não finge autenticação quando o backend não está configurado', () async {
    await expectLater(
      repository.signIn(email: 'teste@example.com', password: '123456'),
      throwsA(isA<AuthNotConfiguredException>()),
    );
  });

  test('não finge cadastro quando o backend não está configurado', () async {
    await expectLater(
      repository.signUp(
        email: 'teste@example.com',
        password: '123456',
        displayName: 'Teste',
      ),
      throwsA(isA<AuthNotConfiguredException>()),
    );
  });
}
