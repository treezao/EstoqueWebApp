# AGENTS.md

## Projeto

Este repositório contém o sistema de estoque dos laboratórios do CAC/UFSC, publicado no site `labscacbnu.sites.ufsc.br` como uma integração WordPress. O sistema é usado para cadastrar locais, itens, estoque físico, solicitações de empréstimo/devolução e relatórios/movimentações.

A aplicação não é um plugin WordPress isolado: a lógica PHP está acoplada ao tema `balasana-wpcom`, e as páginas são inseridas via shortcodes. Evite transformar isso em plugin ou framework novo sem pedido explícito.

## Stack e arquitetura

- WordPress + tema `wp-content/themes/balasana-wpcom`.
- Backend PHP procedural com hooks `wp_ajax_*` em `function_estoque.php`.
- Frontend em jQuery, DataTables, Bootstrap, Font Awesome e Select2.
- Fragmentos HTML em `bibEstoque/*.html`.
- Scripts de UI em `bibEstoque/*.js`.
- Banco MariaDB/MySQL, com dumps em `DBs/`.
- Credenciais e caminhos privados são carregados de `private/serverdata.php`, fora do repositório público.

## Arquivos principais

- `wp-content/themes/balasana-wpcom/function_estoque.php`: validações, conexão MySQL, handlers AJAX e regras de estoque/solicitações.
- `wp-content/themes/balasana-wpcom/custom-shortcodes.php`: registra shortcodes e enfileira scripts/estilos.
- `wp-content/themes/balasana-wpcom/functions.php`: funções do tema Balasana; mexer somente se a tarefa envolver o tema.
- `bibEstoque/funcoes_estoque.js`: funções de UI e chamadas AJAX.
- `bibEstoque/init*.js`: inicialização de cada tela.
- `bibEstoque/tab*.html`: marcação das páginas/telas.
- `DBs/wpestoque_v1.0_limpa.sql`: schema base, incluindo tabelas do estoque e do WordPress.
- `ToDoList.txt`: backlog histórico em português.

## Modelo de domínio

Tabelas próprias do sistema:

- `localizacao`: locais/laboratórios onde itens ficam armazenados.
- `item`: cadastro do item, com tipo `Consumo` ou `Permanente`.
- `estoque`: saldo por item/local; itens permanentes podem usar `patrimonio`.
- `solicitacao`: pedidos de empréstimo/devolução, com estados `solicitado`, `atendido`, `devolvido`, `cancelado`.
- `movimentacoes`: trilha de auditoria de adições, alterações, empréstimos, devoluções, baixas, movimentações e cancelamentos.

Regras importantes:

- Todo handler AJAX deve validar método POST, nonce WordPress e usuário logado.
- A resposta padrão é JSON via `$cf_data`, encerrada por `finaliza()`.
- Alterações de estoque/solicitação devem registrar movimentação quando aplicável.
- `qt` é a quantidade total em estoque; `qtEmprestada` representa a parcela atualmente emprestada.
- Saldo disponível = `qt - qtEmprestada`.
- `Consumo`: em geral agrega quantidade por item/local.
- `Permanente`: pode ter registros separados por patrimônio.

## Shortcodes publicados

- `[estoque_locais]`
- `[estoque_itens]`
- `[estoque_estoque]`
- `[estoque_solicitacoes]`
- `[estoque_gerencia_solicitacoes]`
- `[estoque_gerencia_relatorios]`

## Handlers AJAX atuais

- Locais: `getLocais`, `get1Local`, `addLocal`, `alteraLocal`.
- Itens: `getItens`, `get1Item`, `addItem`, `alteraItem`.
- Estoque: `getEstoque`, `get1Estoque`, `alteraEstoque`; internamente usa `addEstoque`, `movEstoque`, `remEstoque`.
- Solicitações: `addSolicitacao`, `getSolicitacao`, `cancelaSolicitacao`, `getSolicitacaoTudo`, `get1Solicitacao`, `cancelaSolicitacaoGerencia`, `atendeSolicitacao`, `devolveSolicitacao`.
- Relatórios: `getRelatorioEstoque`, `getRelatorioSolicitacao`, `getRelatorioMovimentacao`.

## Convenções de edição

- Preservar nomes de funções, ações AJAX, nonces e IDs HTML, salvo quando a tarefa pedir refatoração coordenada.
- Manter compatibilidade com WordPress/UFSC e com o caminho de produção `/home/labscacbnu/public_html`.
- Não commitar `private/serverdata.php`, credenciais, senhas, dumps com dados sensíveis ou logs de debug.
- Não alterar dumps SQL de produção sem criar uma migração ou explicar exatamente o impacto.
- Preferir mudanças pequenas e rastreáveis; este sistema roda em ambiente institucional, então evite “reescrever tudo”.
- Mensagens e comentários do domínio podem permanecer em português.

## Segurança e qualidade

Há SQL montado por concatenação em vários pontos. Para qualquer manutenção relevante, preferir `prepare`, sanitização WordPress e validação de tipos antes de tocar no banco. Não introduzir novos pontos de SQL injection, XSS ou vazamento de dados.

Ao modificar handlers AJAX:

1. Validar POST, nonce e usuário.
2. Validar presença e tipo dos campos `$_POST`.
3. Sanitizar strings e converter IDs/quantidades para inteiros.
4. Usar transação quando houver múltiplas escritas dependentes.
5. Manter a estrutura JSON esperada pelo JavaScript existente.
6. Atualizar o arquivo de contexto em `.codex/` quando a regra de negócio mudar.

## Como testar localmente

Não há testes automatizados neste snapshot. Para mudanças no sistema:

- Verificar sintaxe PHP: `php -l arquivo.php`.
- Verificar sintaxe JS: `node --check arquivo.js`, quando Node estiver disponível.
- Subir WordPress local com MySQL/MariaDB e importar `DBs/wpestoque_v1.0_limpa.sql` ou um dump preenchido apropriado.
- Criar/ajustar `private/serverdata.php` fora do repositório com as variáveis esperadas por `function_estoque.php`: `$servername`, `$username`, `$password`, `$dbname`, `$port`, `$path_debug_file`.
- Testar as páginas WordPress que usam os shortcodes acima.

## Quando estiver em dúvida

Antes de alterar regras de estoque, leia:

- `.codex/project-context.md`
- `.codex/business-rules.md`
- `.codex/security-notes.md`
- `DBs/wpestoque_v1.0_limpa.sql`
- `ToDoList.txt`
