#!/usr/bin/env bash
set -euo pipefail
cd "$(cd "$(dirname "$0")" && pwd)/.."

if ! command -v docker >/dev/null 2>&1; then
  echo "Erro: Docker não encontrado. Instale o Docker antes de continuar."
  exit 1
fi

if [ ! -f .env ]; then
  echo "Erro: arquivo .env ausente. Copie .env.example para .env e defina BROW_PASSWORD."
  exit 1
fi

if grep -qE '^BROW_PASSWORD=(troque_por_uma_senha_forte_e_segura|[[:space:]]*)$' .env; then
  echo "Erro: BROW_PASSWORD está com valor padrão ou vazio. Defina uma senha forte em .env."
  exit 1
fi

if ! docker volume inspect browser-profile >/dev/null 2>&1; then
  echo "Criando volume Docker browser-profile..."
  docker volume create browser-profile >/dev/null
fi

echo "Ajustando permissões do volume browser-profile..."
docker run --rm -v browser-profile:/data alpine sh -c 'chown -R 1000:1000 /data || true'

echo "Subindo o serviço brow-browser..."
docker compose up -d brow-browser

echo "Serviço iniciado. Acesse http://127.0.0.1:5800 no seu navegador local ou pelo encaminhamento de portas do Codespaces."
