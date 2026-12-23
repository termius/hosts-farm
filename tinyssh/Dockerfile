FROM base

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends tinysshd ucspi-tcp && \
  rm -rf /var/lib/apt/lists/*

ADD entrypoint.sh /usr/bin/entrypoint.sh
ADD sshd_configs_raw /tmp/
ADD keys /tmp/
RUN chmod +x /usr/bin/entrypoint.sh
ADD sanitize-auth-log.sh /usr/bin/sanitize-auth-log.sh
RUN chmod +x /usr/bin/sanitize-auth-log.sh
RUN tinysshd-makekey /etc/tinyssh/sshkeydir

ENTRYPOINT ["/usr/bin/entrypoint.sh"]
CMD ["tcpserver", "-HRDl0", "0.0.0.0", "22", "/usr/sbin/tinysshd", "-v", "-s", "/etc/tinyssh/sshkeydir"]
