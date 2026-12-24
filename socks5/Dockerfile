FROM ubuntu:26.04

RUN apt-get update -y && \
  DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends dante-server && \
  rm -rf /var/lib/apt/lists/*
RUN useradd --shell /usr/sbin/nologin -m termius && \
  echo "termius:test" | chpasswd
COPY danted.conf /etc/danted.conf
EXPOSE 1080
CMD ["danted"]
