#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

COMPOSE_FILE="docker-compose.local.yml"

if docker compose version >/dev/null 2>&1; then
	COMPOSE=(docker compose)
elif command -v docker-compose >/dev/null 2>&1; then
	COMPOSE=(docker-compose)
else
	echo "Docker Compose nao encontrado. Instale o plugin 'docker compose' ou o comando 'docker-compose'." >&2
	exit 1
fi

"${COMPOSE[@]}" -f "$COMPOSE_FILE" down -v --remove-orphans
"${COMPOSE[@]}" -f "$COMPOSE_FILE" build --no-cache wordpress
"${COMPOSE[@]}" -f "$COMPOSE_FILE" up -d

echo
echo "Aplicacao disponivel em: http://localhost:8080/WPEstoque"
echo "Admin WordPress:        http://localhost:8080/WPEstoque/wp-admin"
echo "Usuario local:          admin"
echo "Senha local:            admin"
echo "Usuario teste:          user1"
echo "Senha teste:            user1"
