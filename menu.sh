#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "$0")" && pwd)"
export WINEPREFIX="$ROOT/prefix"
export WINEARCH=win64
LOG="$ROOT/registro.log"

if ! command -v zenity >/dev/null 2>&1; then
  echo 'O menu precisa do Zenity. Instale-o pelo Fedora ou use abrir.sh/instalar.sh diretamente.' >&2
  exit 1
fi

if ! command -v wine >/dev/null 2>&1; then
  zenity --error --title='Samsung DeX' --text='O Wine não está instalado. Instale o Wine pelo Fedora e tente novamente.'
  exit 1
fi

choice="$(zenity --list --radiolist --title='Samsung DeX' --text='O que você quer fazer?' --column='' --column='Ação' TRUE 'Instalar ou reparar o DeX' FALSE 'Abrir o DeX' --height=220 --width=420)" || exit 0

if [[ "$choice" == 'Instalar ou reparar o DeX' ]]; then
  "$ROOT/instalar.sh" >"$LOG" 2>&1 || {
    zenity --error --title='Falha na instalação' --text="A instalação falhou. Veja o registro em:\n$LOG"
    exit 1
  }
  INSTALLED="$(find "$WINEPREFIX/drive_c" -type f \( -iname 'SamsungDeX.exe' -o -iname 'DeX.exe' -o -iname '*Samsung*DeX*.exe' \) ! -iname '*Setup*' -print -quit 2>/dev/null || true)"
  if [[ -z "$INSTALLED" ]]; then
    zenity --error --title='Samsung DeX não instalado' --text="O instalador terminou, mas não colocou o aplicativo no prefixo. Veja o registro em:\n$LOG"
    exit 1
  fi
  zenity --info --title='Samsung DeX' --text='Instalação concluída. Agora escolha “Abrir o DeX”.'
  exit 0
fi

APP="$(find "$WINEPREFIX/drive_c" -type f \( -iname 'SamsungDeX.exe' -o -iname 'DeX.exe' -o -iname '*Samsung*DeX*.exe' \) ! -iname '*Setup*' -print -quit 2>/dev/null || true)"
if [[ -z "$APP" ]]; then
  zenity --warning --title='Samsung DeX' --text='Ainda não encontrei o DeX instalado neste prefixo. Escolha “Instalar ou reparar o DeX” primeiro.'
  exit 1
fi
wine "$APP" >"$LOG" 2>&1 || {
  zenity --error --title='Samsung DeX' --text="O DeX não abriu corretamente. O registro do erro está em:\n$LOG"
  exit 1
}
