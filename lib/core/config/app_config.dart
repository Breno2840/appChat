/// Configuração recebida em tempo de compilação.
///
/// Nenhuma credencial real deve ser versionada no repositório.
/// Os valores serão fornecidos futuramente por --dart-define ou CI secrets.
abstract final class AppConfig {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static bool get hasSupabaseConfig =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}
