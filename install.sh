#!/usr/bin/env bash
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -n "${1:-}" ]; then
  DEST="$1/.opencode/skills/rells-engine"
  MODO="projeto: $1"
else
  DEST="${HOME}/.config/opencode/skills/rells-engine"
  MODO="global (OpenCode)"
fi

mkdir -p "$DEST/reference"
cp "$REPO/SKILL.md" "$DEST/SKILL.md"
cp "$REPO/reference/regras-completas.md" "$DEST/reference/regras-completas.md"

echo "RELLS Engine instalado ($MODO)"
echo "Destino: $DEST"
echo
echo "Uso: @rells-engine Analise a transcricao e gere 10 cortes."
