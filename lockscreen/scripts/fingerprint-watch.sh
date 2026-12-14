#!/bin/sh
# Aguarda a digital cadastrada no leitor do ThinkPad e desbloqueia o gtklock.
# Iniciado automaticamente pelo gtklock (lock-command) e interrompido ao desbloquear.
set -u

PIDFILE="${XDG_RUNTIME_DIR:-/tmp}/gtklock-fingerprint.pid"
USER_NAME="$(id -un)"
CHILD=""

# Garante um único watcher por sessão.
if [ -f "$PIDFILE" ]; then
    OLD_PID="$(cat "$PIDFILE" 2>/dev/null || true)"
    if [ -n "$OLD_PID" ] && kill -0 "$OLD_PID" 2>/dev/null; then
        exit 0
    fi
fi
echo "$$" > "$PIDFILE"

cleanup() {
    if [ -n "$CHILD" ]; then
        kill "$CHILD" 2>/dev/null || true
    fi
    if [ "$(cat "$PIDFILE" 2>/dev/null || true)" = "$$" ]; then
        rm -f "$PIDFILE"
    fi
}

trap cleanup EXIT
trap 'exit 0' INT TERM HUP

# Dá tempo do gtklock terminar de montar a tela de bloqueio.
sleep 0.4

while pgrep -x gtklock >/dev/null 2>&1; do
    fprintd-verify "$USER_NAME" >/dev/null 2>&1 &
    CHILD=$!
    wait "$CHILD"
    STATUS=$?
    CHILD=""

    if [ "$STATUS" -eq 0 ]; then
        # Digital reconhecida: SIGUSR1 desbloqueia o gtklock (documentado no man).
        pkill -USR1 -x gtklock 2>/dev/null || true
        exit 0
    fi

    # Sem leitor/impressão cadastrada ou leitura inválida: evita loop quente.
    sleep 0.5
done
