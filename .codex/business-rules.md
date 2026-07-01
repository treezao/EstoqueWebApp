# Regras de negócio

## Entidades

### Localização

Representa um laboratório, sala, almoxarifado ou outro local onde há estoque. Campos principais: `id`, `nome`, `descricao`.

### Item

Representa o tipo de material. Campos principais: `id`, `nome`, `tipo`, `descricao`, `link_manual`, `link_imagem`.

Tipos:

- `Consumo`: item agregado por quantidade.
- `Permanente`: item patrimonial, normalmente controlado por patrimônio.

### Estoque

Associa item e local com quantidade total, quantidade emprestada e patrimônio opcional.

Campos principais:

- `id`
- `iditem`
- `idLocal`
- `qt`
- `qtEmprestada`
- `patrimonio`

Saldo disponível: `qt - qtEmprestada`.

### Solicitação

Pedido de empréstimo/devolução por usuário.

Estados:

- `solicitado`: criado, ainda não atendido.
- `atendido`: empréstimo realizado, aguardando devolução.
- `devolvido`: material devolvido.
- `cancelado`: pedido cancelado antes do atendimento.

Campos de quantidade:

- `qtPedida`
- `qtAtendida`
- `qtDevolvida`

### Movimentações

Auditoria de alterações. Valores de `tipo_movimentacao`:

- `emprestimo`
- `devolucao`
- `baixa`
- `movimentacao`
- `adicao`
- `addLocal`
- `addItem`
- `altLocal`
- `altItem`
- `cancela`
- `devolucaoEBaixa`

## Regras operacionais

- Ao adicionar/alterar locais e itens, registrar movimentação correspondente.
- Ao adicionar, mover ou remover estoque, registrar movimentação.
- Ao criar solicitação, validar saldo disponível para novas solicitações (`qt - qtEmprestada - qtPedida em solicitações com status solicitado`) e não permitir solicitação quando o item não estiver disponível.
- Ao atender solicitação, validar estado `solicitado`, quantidade pedida e saldo disponível.
- Ao atender solicitação, incrementar `estoque.qtEmprestada`.
- Ao devolver solicitação, validar estado `atendido`.
- Ao devolver menos que o atendido, tratar diferença como baixa quando a função assim indicar.
- Cancelamento de solicitação só deve ocorrer antes do atendimento, quando o estado é `solicitado`.
- Relatórios leem estoque, solicitações e movimentações com joins para item, local e usuário.

## Invariantes que devem ser preservadas

- `qt >= 0`.
- `qtEmprestada >= 0`.
- `qtEmprestada <= qt`, salvo se o banco legado já estiver inconsistente e a tarefa for justamente corrigir isso.
- Não permitir atendimento acima do saldo disponível.
- Não permitir devolução acima da quantidade atendida.
- Não perder histórico em `movimentacoes` quando ocorrer escrita relevante.
