# Contexto do projeto para Codex

## Objetivo

Sistema web de estoque para os laboratórios do CAC/UFSC. Permite controlar locais, itens, quantidades em estoque, empréstimos, devoluções, baixas e relatórios de movimentação.

O sistema está integrado a um WordPress institucional. As páginas são montadas com shortcodes e fragmentos HTML, enquanto o backend usa `admin-ajax.php` com ações registradas via `add_action('wp_ajax_*', ...)`.

## Estrutura

```text
.
├── AGENTS.md
├── DBs/
│   ├── wpestoque_v1.0_limpa.sql
│   ├── wpestoque_v1.0_preenchida_localhost.sql
│   ├── wpestoque_v1.0_preenchida_ufsc.sql
│   ├── wpestoque_v1.0_preenchida_ufsc_estoque_somente.sql
│   └── wpestoque_teste_idestoque_solicitacao.sql
├── ToDoList.txt
├── bibEstoque/
│   ├── funcoes_estoque.js
│   ├── initGerencia.js
│   ├── initSolicitacoes.js
│   ├── initTabEstoque.js
│   ├── initTabItens.js
│   ├── initTabLocais.js
│   └── tab*.html
└── wp-content/themes/balasana-wpcom/
    ├── custom-shortcodes.php
    ├── function_estoque.php
    └── functions.php
```

## Fluxo geral

1. Uma página WordPress contém um shortcode, por exemplo `[estoque_estoque]`.
2. `custom-shortcodes.php` enfileira bibliotecas e scripts JS, cria nonces e carrega um arquivo HTML de `bibEstoque/`.
3. O JS inicializa DataTables/formulários e chama `admin-ajax.php` com uma ação.
4. `function_estoque.php` valida POST, nonce, usuário e conexão.
5. O handler executa queries SQL, atualiza `$cf_data` e encerra com JSON por `finaliza()`.

## Dependências externas via CDN

- jQuery 3.7.1.
- DataTables 2.1.3.
- Bootstrap 5.3.3.
- Font Awesome 5.3.1.
- Select2 4.1.0-rc.0.

## Ambiente de produção/local

O código distingue produção da UFSC por `$_SERVER['DOCUMENT_ROOT'] === '/home/labscacbnu/public_html'`.

- Produção: carrega `$_SERVER['DOCUMENT_ROOT'] . '/../private/serverdata.php'`.
- Localhost: carrega `$_SERVER['DOCUMENT_ROOT'] . '/private/serverdata.php'`.

Esse arquivo privado deve definir credenciais do banco e caminho de debug. Nunca inclua esse arquivo no repositório.
