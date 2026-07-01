# Mapa AJAX, shortcodes e telas

## Shortcodes

| Shortcode | Função PHP | HTML carregado | Script de inicialização |
|---|---|---|---|
| `[estoque_locais]` | `pagina_locais` | `bibEstoque/tabConsultaLocais.html` | `bibEstoque/initTabLocais.js` |
| `[estoque_itens]` | `pagina_itens` | `bibEstoque/tabConsultaItens.html` | `bibEstoque/initTabItens.js` |
| `[estoque_estoque]` | `pagina_estoque` | `bibEstoque/tabConsultaEstoque.html` | `bibEstoque/initTabEstoque.js` |
| `[estoque_solicitacoes]` | `pagina_solicitacoes` | `bibEstoque/tabSolicitacoes.html` | `bibEstoque/initSolicitacoes.js` |
| `[estoque_gerencia_solicitacoes]` | `pagina_gerencia_solicitacoes` | `bibEstoque/tabGerencia.html` | `bibEstoque/initGerencia.js` |
| `[estoque_gerencia_relatorios]` | `pagina_gerencia_relatorios` | `bibEstoque/tabRelatorios.html` | `bibEstoque/initGerencia.js` |

## Ações AJAX

| Ação | Nonce esperado | Propósito |
|---|---|---|
| `getLocais` | `nonce_get_Locais` | Lista locais. |
| `get1Local` | `nonce_get_1_Local` | Busca um local. |
| `addLocal` | `nonce_add_Local` | Adiciona local. |
| `alteraLocal` | `nonce_alteraLocal` | Altera local. |
| `getItens` | `nonce_getItens` | Lista itens. |
| `get1Item` | `nonce_get1Item` | Busca um item. |
| `addItem` | `nonce_addItem` | Adiciona item. |
| `alteraItem` | `nonce_alteraItem` | Altera item. |
| `getEstoque` | `nonce_getEstoque` | Lista estoque com item/local. |
| `get1Estoque` | `nonce_get1Estoque` | Busca estoque por item/local. |
| `alteraEstoque` | `nonce_alteraEstoque` | Adiciona, movimenta ou remove estoque. |
| `addSolicitacao` | `nonce_addSolicitacao` | Cria solicitação. |
| `getSolicitacao` | `nonce_getSolicitacao` | Lista solicitações do usuário. |
| `cancelaSolicitacao` | `nonce_cancelaSolicitacao` | Usuário cancela solicitação. |
| `getSolicitacaoTudo` | `nonce_getSolicitacaoTudo` | Gerência lista todas as solicitações. |
| `get1Solicitacao` | `nonce_get1Solicitacao` | Gerência busca uma solicitação. |
| `cancelaSolicitacaoGerencia` | `nonce_cancelaSolicitacaoGerencia` | Gerência cancela solicitação. |
| `atendeSolicitacao` | `nonce_atendeSolicitacao` | Gerência atende solicitação. |
| `devolveSolicitacao` | `nonce_devolveSolicitacao` | Gerência registra devolução. |
| `getRelatorioEstoque` | `nonce_getRelatorioEstoque` | Relatório de estoque. |
| `getRelatorioSolicitacao` | `nonce_getRelatorioSolicitacao` | Relatório de solicitações. |
| `getRelatorioMovimentacao` | `nonce_getRelatorioMovimentacao` | Relatório de movimentações. |
