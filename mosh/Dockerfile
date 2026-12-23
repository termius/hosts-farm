FROM base

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends mosh iproute2 && \
  rm -rf /var/lib/apt/lists/*

ADD mosh/entrypoint.sh /usr/bin/entrypoint.sh
ADD mosh/sshd_config /etc/ssh/sshd_config
ADD keys /tmp/

RUN chmod +x /usr/bin/entrypoint.sh
ADD sanitize-auth-log.sh /usr/bin/sanitize-auth-log.sh
ADD zshrc /tmp/
RUN chmod +x /usr/bin/sanitize-auth-log.sh

CMD /usr/bin/entrypoint.sh
