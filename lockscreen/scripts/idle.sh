#!/bin/sh
# Bloqueio automático por inatividade (swayidle)
# 300s (5 min)  -> bloqueia a tela com o tema estilo macOS
# 600s (10 min) -> desliga o monitor para economizar bateria
# before-sleep  -> garante a tela bloqueada antes de suspender/fechar a tampa
set -u

LOCK="$HOME/.config/gtklock/scripts/lock.sh"

# Evita duas instâncias do swayidle disputando o idle.
if pgrep -x swayidle >/dev/null 2>&1; then
    pkill -x swayidle 2>/dev/null || true
    sleep 0.2
fi

exec swayidle \
    timeout 300 "$LOCK" \
    timeout 600 "niri msg action power-off-monitors" \
    before-sleep "$LOCK"
