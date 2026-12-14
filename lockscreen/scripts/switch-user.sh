#!/bin/sh
# Troca de usuário: encerra a sessão atual e volta para a tela de login (ly).
if command -v niri >/dev/null 2>&1 && niri msg action quit >/dev/null 2>&1; then
    exit 0
fi

if [ -n "${XDG_SESSION_ID:-}" ] && command -v loginctl >/dev/null 2>&1; then
    loginctl terminate-session "$XDG_SESSION_ID" >/dev/null 2>&1 &
fi
