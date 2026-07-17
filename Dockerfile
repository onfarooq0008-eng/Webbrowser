FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    wget \
    curl \
    xvfb \
    x11vnc \
    novnc \
    websockify \
    supervisor \
    python3 \
    ca-certificates \
    fonts-liberation \
    && rm -rf /var/lib/apt/lists/*


# Install Google Chrome
RUN wget -q https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
    && apt update \
    && apt install -y ./google-chrome-stable_current_amd64.deb \
    && rm google-chrome-stable_current_amd64.deb


RUN mkdir -p /root/.vnc

RUN x11vnc -storepasswd password /root/.vnc/passwd


COPY start.sh /start.sh
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

RUN chmod +x /start.sh

EXPOSE 8080

CMD ["/usr/bin/supervisord","-n"]
