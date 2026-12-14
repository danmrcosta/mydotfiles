#!/bin/sh
# Tela de bloqueio estilo macOS (gtklock)
set -eu

DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"

# Evita abrir duas telas de bloqueio ao mesmo tempo.
if pgrep -x gtklock >/dev/null 2>&1; then
    exit 0
fi

# Datas em português (o GDateTime usa LC_TIME).
export LC_TIME=pt_BR.UTF-8

exec gtklock \
    -c "$DIR/config.ini" \
    -s "$DIR/style.css" \
    -x "$DIR/layout.ui" \
    -b "$DIR/assets/sabrina-lock.jpg" \
    -L "$DIR/scripts/fingerprint-watch.sh" \
    -U "$DIR/scripts/fingerprint-stop.sh" \
    --userswitch-command "$DIR/scripts/switch-user.sh" \
    "$@"
