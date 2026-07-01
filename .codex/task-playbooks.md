# Playbooks para tarefas frequentes

## Adicionar campo a uma entidade

1. Atualizar schema/migração SQL em `DBs/` ou criar arquivo novo de migração.
2. Atualizar handler PHP correspondente em `function_estoque.php`.
3. Atualizar HTML em `bibEstoque/tab*.html`.
4. Atualizar JS em `bibEstoque/funcoes_estoque.js` e inicializador se necessário.
5. Garantir sanitização e validação.
6. Atualizar documentação em `.codex/` se a regra mudar.

## Corrigir bug em uma ação AJAX

1. Localizar a ação em `function_estoque.php` com `add_action('wp_ajax_<acao>', ...)`.
2. Localizar a chamada JS em `bibEstoque/funcoes_estoque.js`.
3. Conferir nonce criado em `custom-shortcodes.php`.
4. Conferir campos esperados no HTML.
5. Ajustar mantendo o formato JSON esperado pelo callback JS.
6. Rodar `php -l` no PHP alterado e `node --check` no JS alterado, se disponível.

## Refatorar SQL para prepared statements

1. Preservar a lógica e as mensagens existentes quando possível.
2. Converter campos numéricos com `(int)`.
3. Sanitizar campos textuais antes do prepare.
4. Usar transações em sequências de escrita dependentes.
5. Testar caminho de sucesso e falhas de validação.

## Criar relatório

1. Verificar se o relatório pertence à tela de gerência.
2. Criar handler `wp_ajax_*` em `function_estoque.php`.
3. Criar nonce em `custom-shortcodes.php` na função da página de relatórios.
4. Criar função JS em `funcoes_estoque.js`.
5. Atualizar `tabRelatorios.html`.
6. Preferir retorno JSON tabular compatível com DataTables ou CSV já usado por `arrayToCsv`/`downloadBlob`.
