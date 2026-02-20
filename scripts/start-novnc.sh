#!/usr/bin/env bash
set -euo pipefail

export DISPLAY=:1

Xvfb :1 -screen 0 1024x768x24 &
for _ in $(seq 1 50); do
  if [ -S /tmp/.X11-unix/X1 ]; then
    break
  fi
  sleep 0.1
done

x11vnc -display :1 -forever -shared -rfbport 5900 -nopw -listen 0.0.0.0 &
websockify --web /usr/share/novnc 6080 localhost:5900 &

exec xterm -fa Monospace -fs 14 -fullscreen -bg black -fg green -e "cmatrix -b"
