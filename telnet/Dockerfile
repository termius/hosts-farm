FROM base

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends xinetd telnetd && \
  rm -rf /var/lib/apt/lists/*

ADD telnet/telnet /etc/xinetd.d/
ADD telnet/entrypoint.sh /usr/bin/entrypoint.sh
ADD zshrc /tmp/

RUN chmod +x /usr/bin/entrypoint.sh

ENTRYPOINT /usr/bin/entrypoint.sh
