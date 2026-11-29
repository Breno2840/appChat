# Backend Supabase

A infraestrutura Supabase é configurada fora deste repositório. Este diretório
documenta o contrato esperado pelo aplicativo, sem incluir URLs privadas,
senhas, tokens ou chaves de serviço.

## Regras de segurança obrigatórias

- Nunca colocar a chave `service_role` no aplicativo Flutter.
- Usar somente a chave pública/anon ou publishable no cliente.
- Habilitar RLS em todas as tabelas expostas pela API.
- Não permitir que um usuário leia ou altere perfis privados de terceiros sem
  uma regra explícita de produto.
- Mensagens só podem ser lidas por seus participantes.
- Uploads devem validar autenticação, propriedade e limites de tamanho/tipo.
- Segredos administrativos permanecem em ambiente de servidor.

## Modelo inicial previsto

### profiles
- `id`: UUID, referência a `auth.users.id`.
- `display_name`: nome público.
- `bio`: biografia opcional.
- `avatar_url`: URL/chave do avatar opcional.
- `created_at`, `updated_at`: timestamps.

### messages
A tabela de mensagens será desenhada quando as regras de conversas individuais
forem fechadas, para não criar um modelo incompleto que depois precise ser
migrado. O mínimo esperado inclui remetente, destinatário/conversa, conteúdo,
tipo, timestamps e estado de entrega/leitura.

## Configuração local do cliente

Forneça `SUPABASE_URL` e a chave pública em tempo de compilação via
`--dart-define`. Não versionar arquivos de ambiente reais.
