# Schema funcional do sistema de estoque

Fonte principal: `DBs/wpestoque_v1.0_limpa.sql`.

## `localizacao`

- `id`: bigint unsigned, chave.
- `nome`: nome curto do local.
- `descricao`: descrição do local.

## `item`

- `id`: bigint unsigned, chave.
- `nome`: nome do item.
- `tipo`: enum `Consumo` ou `Permanente`.
- `descricao`: descrição do item.
- `link_manual`: link para manual.
- `link_imagem`: link para imagem.

## `estoque`

- `id`: bigint unsigned, chave.
- `iditem`: FK lógica para `item.id`.
- `idLocal`: FK lógica para `localizacao.id`.
- `qt`: quantidade total.
- `qtEmprestada`: quantidade emprestada.
- `patrimonio`: número de patrimônio opcional.

## `solicitacao`

- `id`: bigint unsigned, chave.
- `idUsuario`: usuário WordPress.
- `idEstoque`: FK lógica para `estoque.id`.
- `dataSolicitacao`, `dataAtendimento`, `dataDevolucao`.
- `qtPedida`, `qtAtendida`, `qtDevolvida`.
- `profResponsavel`.
- `status`: `solicitado`, `atendido`, `devolvido`, `cancelado`.
- `obs`.

## `movimentacoes`

- `id`: bigint unsigned, chave.
- `idUsuario`: usuário WordPress.
- `idItem`, `idLocalOrigem`, `idLocalDestino`, `idSolicitacao`.
- `patrimonio`, `data`, `qt`.
- `tipo_movimentacao`.
- `obs`.

## Tabelas WordPress usadas

O sistema usa usuários WordPress e consulta `wp_usermeta`, especialmente `meta_key='nome_completo'` em relatórios e listagens de solicitações.
