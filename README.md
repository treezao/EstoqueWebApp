# Estoque WebApp CAC/UFSC

Sistema web de estoque dos laboratorios do CAC/UFSC, integrado a um site WordPress. A aplicacao permite cadastrar locais, itens, saldos de estoque, solicitacoes de emprestimo/devolucao e consultar relatorios de movimentacao.

O codigo da aplicacao fica acoplado ao tema WordPress `balasana-wpcom`, com paginas publicadas por shortcodes e chamadas AJAX para handlers PHP em `function_estoque.php`.

## Executar em desenvolvimento com Docker

Pre-requisitos:

- Docker instalado.
- Docker Compose instalado como plugin `docker compose` ou como comando legado `docker-compose`.
- Acesso a internet no build para baixar os temas WordPress `balasana` e `varia` do repositorio publico `Automattic/themes`, alem dos plugins `content-control` e `user-menus` do WordPress.org.

Para reconstruir e subir o ambiente local:

```bash
./run-local-docker.sh
```

O script executa:

- Derruba containers anteriores deste Compose.
- Remove o volume local do MariaDB.
- Reconstrui a imagem WordPress.
- Instala os temas WordPress reais `balasana-wpcom` e `varia-wpcom`.
- Instala os plugins usados pelo dump local: `content-control` e `user-menus`.
- Reimporta o dump `DBs/wpestoque_v1.0_limpa.sql`.
- Sobe WordPress e MariaDB.

Depois de subir, acesse:

```text
Aplicacao:       http://localhost:8080/WPEstoque/
Admin WordPress: http://localhost:8080/WPEstoque/wp-admin
Usuario local:   admin
Senha local:     admin
Usuario teste:   user1
Senha teste:     user1
```

O usuario `user1` e criado apenas no ambiente Docker local, pelo script SQL em `docker/db/02-local-url.sql`, com email `user1@email.com` e papel `subscriber`.

Para verificar o status dos containers:

```bash
docker-compose -f docker-compose.local.yml ps
```

Se estiver usando o plugin novo do Compose:

```bash
docker compose -f docker-compose.local.yml ps
```

Para ver logs do WordPress:

```bash
docker-compose -f docker-compose.local.yml logs --tail=80 wordpress
```

O ambiente local e descartavel: cada execucao de `./run-local-docker.sh` remove o volume do banco e restaura os dados a partir do dump.
