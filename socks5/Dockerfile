FROM ubuntu:26.04

RUN apt-get update -y && \
  DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends dante-server && \
  rm -rf /var/lib/apt/lists/*
ENV SOCKS_USER=termius SOCKS_PASSWORD=test
RUN useradd --shell /usr/sbin/nologin -m $SOCKS_USER && \
  echo "$SOCKS_USER:$SOCKS_PASSWORD" | chpasswd
COPY danted.conf /etc/danted.conf
EXPOSE 1080
CMD ["danted"]
