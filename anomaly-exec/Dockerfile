FROM base

ADD sshd_configs_raw /tmp/
ADD keys /tmp/

ADD entrypoint.sh /usr/bin/entrypoint.sh
RUN chmod +x /usr/bin/entrypoint.sh

ADD sanitize-auth-log.sh /usr/bin/sanitize-auth-log.sh
RUN chmod +x /usr/bin/sanitize-auth-log.sh
ADD anomaly-exec/bashrc /tmp/
ADD zshrc /tmp/

ARG SSH_SERVER_NAME=OpenSSH
# The name must be as long as "OpenSSH": this patches the binaries in place.
RUN sed -i "s/OpenSSH_\([0-9.]*p[0-9]\)/${SSH_SERVER_NAME}_\1/g" /usr/sbin/sshd /usr/lib/openssh/sshd-*

ENTRYPOINT ["/usr/bin/entrypoint.sh"]
CMD /usr/sbin/sshd -D
