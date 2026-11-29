import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/unconfigured_auth_repository.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';

/// Repositório padrão. Será substituído pela implementação Supabase
/// quando a configuração privada do backend estiver disponível.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return const UnconfiguredAuthRepository();
});

/// Estado de sessão emitido pelo provedor de autenticação.
final authStateProvider = StreamProvider<AuthUser?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges;
});

/// Estado das operações iniciadas pela interface de autenticação.
final authControllerProvider =
    StateNotifierProvider<AuthController, AsyncValue<void>>((ref) {
  return AuthController(ref.watch(authRepositoryProvider));
});

class AuthController extends StateNotifier<AsyncValue<void>> {
  AuthController(this._repository) : super(const AsyncData(null));

  final AuthRepository _repository;

  Future<void> signIn({required String email, required String password}) async {
    await _run(() => _repository.signIn(email: email, password: password));
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    await _run(() => _repository.signUp(
          email: email,
          password: password,
          displayName: displayName,
        ));
  }

  Future<void> sendPasswordResetEmail(String email) async {
    await _run(() => _repository.sendPasswordResetEmail(email));
  }

  Future<void> signOut() async {
    await _run(_repository.signOut);
  }

  Future<void> _run(Future<Object?> Function() operation) async {
    state = const AsyncLoading();
    try {
      await operation();
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}
