FROM base

ADD keyboard-interactive-edgecases/sshd_config /tmp
ADD keys /tmp/

ADD keyboard-interactive-edgecases/entrypoint.sh /usr/bin/entrypoint.sh
ADD zshrc /tmp/

RUN chmod +x /usr/bin/entrypoint.sh
CMD /usr/bin/entrypoint.sh
