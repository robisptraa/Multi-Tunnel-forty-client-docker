FROM debian:bookworm-slim

RUN apt-get update && \
    apt-get install -y openfortivpn privoxy ppp && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /etc/openfortivpn

EXPOSE 8118

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]