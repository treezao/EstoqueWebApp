#!/usr/bin/env bash
set -e

mkdir -p /var/www/html/private

cat > /var/www/html/private/serverdata.php <<'PHP'
<?php
$servername = getenv('ESTOQUE_DB_HOST') ?: 'db';
$username = getenv('ESTOQUE_DB_USER') ?: 'wordpress';
$password = getenv('ESTOQUE_DB_PASSWORD') ?: 'wordpress';
$dbname = getenv('ESTOQUE_DB_NAME') ?: 'wordpress';
$port = getenv('ESTOQUE_DB_PORT') ?: 3306;
$path_debug_file = getenv('ESTOQUE_DEBUG_FILE') ?: '/tmp/wpestoque-debug.log';
PHP

ln -sfn /var/www/html /var/www/html/WPEstoque

exec docker-entrypoint.sh "$@"
