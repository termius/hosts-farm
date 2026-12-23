FROM base

ADD multiple-auths/entrypoint.sh /usr/bin/entrypoint.sh
ADD multiple-auths/sshd_config /etc/ssh/sshd_config
ADD keys /tmp/
ADD zshrc /tmp/

RUN chmod +x /usr/bin/entrypoint.sh
CMD /usr/bin/entrypoint.sh
