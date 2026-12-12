#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "$0")" && pwd)"
export WINEPREFIX="$ROOT/prefix"
APP="$(find "$WINEPREFIX/drive_c" -type f \( -iname 'SamsungDeX.exe' -o -iname 'DeX.exe' \) -print -quit 2>/dev/null || true)"
if [[ -z "$APP" ]]; then
  echo 'Não encontrei o executável do DeX. Rode instalar.sh primeiro.' >&2
  exit 1
fi
wine "$APP" "$@"
