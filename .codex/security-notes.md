# Notas de segurança e manutenção

## Pontos de atenção atuais

O código atual usa várias queries SQL por concatenação de strings com `$_POST`. Isso deve ser tratado com cuidado. Em novas alterações, evite repetir esse padrão.

Riscos principais:

- SQL injection em IDs, textos e observações.
- XSS se mensagens/observações forem renderizadas sem escape no frontend.
- Inconsistência de estoque quando múltiplas queries dependentes são executadas sem transação.
- Vazamento de detalhes internos via `msg2` com SQL e erros do banco.
- Fragilidade por dependência de caminhos absolutos de produção/local.

## Recomendações para novas mudanças

- Usar `$cf_conn->prepare()` ou APIs WordPress adequadas para SQL.
- Converter IDs e quantidades com `(int)` após validar presença.
- Sanitizar strings com funções WordPress como `sanitize_text_field`, `sanitize_textarea_field` ou equivalente conforme o campo.
- Escapar saída no HTML/JS quando exibir dados vindos do banco.
- Usar transações para operações que atualizam múltiplas tabelas, por exemplo solicitação + estoque + movimentação.
- Não retornar SQL bruto ao usuário final em produção.
- Manter nonces separados por ação, como já acontece hoje.

## Arquivos que não devem entrar no repositório

- `private/serverdata.php`.
- Dumps reais com dados pessoais/sensíveis.
- Logs de debug.
- Credenciais do banco, tokens, senhas e chaves.
