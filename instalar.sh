#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "$0")" && pwd)"
export WINEPREFIX="$ROOT/prefix"
export WINEARCH=win64

for tool in wine wineboot winetricks; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Dependência ausente: $tool. Instale Wine e Winetricks no Fedora e tente novamente." >&2
    exit 1
  fi
done

if [[ ! -f "$ROOT/SamsungDeXSetupWin.exe" ]]; then
  echo "Coloque o instalador oficial SamsungDeXSetupWin.exe nesta pasta." >&2
  exit 1
fi

wineboot --init
winetricks -q dotnet48 arial
wine "$ROOT/SamsungDeXSetupWin.exe" /quiet /norestart

APP="$(find "$WINEPREFIX/drive_c" -type f \( -iname 'SamsungDeX.exe' -o -iname 'DeX.exe' \) -print -quit 2>/dev/null || true)"
if [[ -z "$APP" ]]; then
  echo "O instalador terminou sem instalar o Samsung DeX. Consulte os logs em: $WINEPREFIX/drive_c/users/$USER/AppData/Local/Temp" >&2
  exit 1
fi
echo "Samsung DeX instalado: $APP"
