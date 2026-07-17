#!/bin/bash

export DISPLAY=:0

# Start virtual screen
Xvfb :0 -screen 0 1280x720x24 -ac &

sleep 5

# Start Chromium
chromium-browser \
--no-sandbox \
--disable-dev-shm-usage \
--disable-gpu \
--start-maximized \
https://www.google.com &


sleep 5

# Start VNC server
x11vnc \
-display :0 \
-rfbauth /root/.vnc/passwd \
-forever \
-shared \
-bg


sleep 3

# Start noVNC correctly
websockify \
--web=/usr/share/novnc \
8080 localhost:5900
