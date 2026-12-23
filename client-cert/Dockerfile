FROM base

ADD client-cert/entrypoint.sh /usr/bin/entrypoint.sh
ADD client-cert/sshd_config /etc/ssh/sshd_config
ADD client-cert/ca.pub /etc/ssh/ca.pub
ADD zshrc /tmp/

RUN chmod +x /usr/bin/entrypoint.sh
CMD /usr/bin/entrypoint.sh
