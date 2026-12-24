FROM base

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends dropbear && \
  rm -rf /var/lib/apt/lists/*

ADD entrypoint.sh /usr/bin/entrypoint.sh
ADD sshd_configs_raw /tmp/
ADD keys /tmp/
ADD dropbear/dropbear_config /etc/config/dropbear

RUN chmod +x /usr/bin/entrypoint.sh
ENTRYPOINT ["/usr/bin/entrypoint.sh"]
CMD ["/bin/sh", "-c", "exec dropbear -w -s -G remote -F -r ${DROPBEAR_KEY_FILE:-/etc/dropbear/dropbear_rsa_host_key}"]
