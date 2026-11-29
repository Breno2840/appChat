import '../entities/auth_user.dart';

/// Contrato da autenticação. A implementação concreta será conectada ao
/// Supabase quando as credenciais e políticas do backend estiverem prontas.
abstract interface class AuthRepository {
  Stream<AuthUser?> get authStateChanges;

  Future<AuthUser> signIn({
    required String email,
    required String password,
  });

  Future<AuthUser> signUp({
    required String email,
    required String password,
    required String displayName,
  });

  Future<void> sendPasswordResetEmail(String email);

  Future<void> signOut();
}
