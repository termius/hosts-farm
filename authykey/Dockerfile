FROM base

RUN curl -O 'https://raw.githubusercontent.com/authy/authy-ssh/master/authy-ssh'

ADD authykey/entrypoint.sh /usr/bin/entrypoint.sh
ADD authykey/sshd_config /etc/ssh/sshd_config
ADD authykey/id_rsa.pub /tmp/id_rsa.pub
ADD zshrc /tmp/

RUN chmod +x /usr/bin/entrypoint.sh
ENTRYPOINT /usr/bin/entrypoint.sh
CMD /usr/sbin/sshd -D
