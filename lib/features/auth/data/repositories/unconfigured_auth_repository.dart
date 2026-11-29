import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';

/// Implementação temporária explícita: evita simular logins bem-sucedidos
/// antes de existir um backend configurado.
class UnconfiguredAuthRepository implements AuthRepository {
  const UnconfiguredAuthRepository();

  @override
  Stream<AuthUser?> get authStateChanges => const Stream.empty();

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    throw const AuthNotConfiguredException();
  }

  @override
  Future<AuthUser> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    throw const AuthNotConfiguredException();
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    throw const AuthNotConfiguredException();
  }

  @override
  Future<void> signOut() async {}

}

class AuthNotConfiguredException implements Exception {
  const AuthNotConfiguredException();

  @override
  String toString() =>
      'A autenticação ainda não foi configurada. Conecte o backend para continuar.';
}
