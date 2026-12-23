FROM base

RUN curl -O 'https://raw.githubusercontent.com/authy/authy-ssh/master/authy-ssh'

ADD authypass/entrypoint.sh /usr/bin/entrypoint.sh
ADD authypass/sshd_config /etc/ssh/sshd_config
ADD authypass/set_password.sh /usr/bin/set_password.sh
ADD zshrc /tmp/

RUN chmod +x /usr/bin/entrypoint.sh /usr/bin/set_password.sh
ENTRYPOINT /usr/bin/entrypoint.sh
CMD /usr/sbin/sshd -D
