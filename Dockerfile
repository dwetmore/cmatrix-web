FROM debian:bookworm-slim

WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        cmatrix \
        xterm \
        xvfb \
        x11vnc \
        novnc \
        websockify \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY scripts/start-novnc.sh /app/start-novnc.sh
RUN chmod +x /app/start-novnc.sh

EXPOSE 6080

CMD ["/app/start-novnc.sh"]
