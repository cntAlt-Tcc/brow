#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v bash >/dev/null 2>&1; then
  echo "Erro: bash não encontrado."
  exit 1
fi

exec bash "$(pwd)/scripts/start-browser.sh"
