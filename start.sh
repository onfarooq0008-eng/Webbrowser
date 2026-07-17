#!/bin/bash

export DISPLAY=:0

Xvfb :0 -screen 0 1280x720x24 &

sleep 3


chromium-browser \
--no-sandbox \
--disable-dev-shm-usage \
--start-maximized \
https://www.google.com &


x11vnc \
-display :0 \
-rfbauth /root/.vnc/passwd \
-forever \
-shared \
-bg


websockify \
--web=/usr/share/novnc/ \
8080 localhost:5900
