#!/bin/sh
# Interrompe o watcher de digital quando a tela é desbloqueada.
PIDFILE="${XDG_RUNTIME_DIR:-/tmp}/gtklock-fingerprint.pid"

if [ -f "$PIDFILE" ]; then
    PID="$(cat "$PIDFILE" 2>/dev/null || true)"
    if [ -n "$PID" ] && kill -0 "$PID" 2>/dev/null; then
        kill "$PID" 2>/dev/null || true
        pkill -P "$PID" 2>/dev/null || true
    fi
    rm -f "$PIDFILE"
fi
