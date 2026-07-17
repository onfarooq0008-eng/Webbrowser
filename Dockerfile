FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    chromium-browser \
    xvfb \
    x11vnc \
    novnc \
    websockify \
    supervisor \
    python3 \
    wget \
    curl \
    net-tools \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /root/.vnc

RUN x11vnc -storepasswd password /root/.vnc/passwd

COPY start.sh /start.sh
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

RUN chmod +x /start.sh

EXPOSE 8080

CMD ["/usr/bin/supervisord","-n"]
