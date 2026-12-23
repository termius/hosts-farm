FROM base

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends pass && \
  rm -rf /var/lib/apt/lists/*

ADD sshd_configs_raw /tmp/
ADD keys /tmp/

ADD hostkey-order/entrypoint.sh /usr/bin/entrypoint.sh
RUN chmod +x /usr/bin/entrypoint.sh

ADD sanitize-auth-log.sh /usr/bin/sanitize-auth-log.sh
ADD zshrc /tmp/
RUN chmod +x /usr/bin/sanitize-auth-log.sh

ENTRYPOINT ["/usr/bin/entrypoint.sh"]
CMD /usr/sbin/sshd -D

