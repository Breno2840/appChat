# SecureTalk

Aplicativo de mensagens em Flutter, planejado para utilizar os serviços nativos do Supabase.

## Estado atual

Fundação inicial do projeto:

- Flutter com Material 3 e temas claro/escuro.
- Identificador Android definido como `com.breno2840.securetalk` na geração da plataforma.
- Riverpod preparado para gerenciamento de estado.
- GoRouter preparado para navegação.
- Configuração do Supabase prevista por variáveis de compilação, sem credenciais no código.
- GitHub Actions para análise estática, testes e geração de APK Android (artefato de CI).

## Requisitos

- Flutter stable (Dart 3.4 ou superior).
- Android Studio ou VS Code com ferramentas Flutter.

## Executar

```bash
flutter pub get
flutter run
```

## Verificações

```bash
flutter analyze --fatal-infos
flutter test
```

## Configuração do backend

As credenciais do Supabase não fazem parte deste repositório. Quando o backend for configurado, forneça os valores localmente:

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://SEU-PROJETO.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=SUA_CHAVE_PUBLICA
```

Nunca coloque a chave `service_role`, senhas do banco ou outros segredos no aplicativo Flutter.

## Estrutura

```text
lib/
  app/
  core/
    config/
    theme/
  features/
    home/
  main.dart
test/
```

## Próximas etapas

1. Definir o modelo de dados e políticas RLS.
2. Integrar Supabase Auth.
3. Criar e manter perfis.
4. Implementar lista de conversas e mensagens em tempo real.
5. Adicionar upload privado de mídias.
