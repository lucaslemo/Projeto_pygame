#!/bin/sh
set -e

# Display virtual do tamanho da janela do jogo (550x590 + margem)
Xvfb :99 -screen 0 600x640x24 -nolisten tcp &
XVFB_PID=$!

# Espera o display ficar pronto
for _ in $(seq 1 50); do
    [ -e /tmp/.X11-unix/X99 ] && break
    sleep 0.1
done

x11vnc -display :99 -forever -shared -nopw -quiet -bg
websockify --web=/usr/share/novnc 8080 localhost:5900 &

cd /app
python -u main.py

kill "$XVFB_PID" 2>/dev/null || true
