# Copyright (c) 2022 Termius Corporation.
FROM ubuntu:26.04 AS builder

RUN mkdir /app && apt-get update -y && \
  apt-get install -y --no-install-recommends gcc libc6-dev libpam0g-dev
ADD keyboard-interactive-custom/termius-pam.c /app/termius-pam.c
WORKDIR /app/
RUN gcc -fPIC -c termius-pam.c && gcc -shared -o termius-pam.so termius-pam.o -lpam

FROM base

ADD keyboard-interactive-pass/entrypoint.sh /usr/bin/entrypoint.sh
ADD keyboard-interactive-pass/sshd_config /etc/ssh/sshd_config
ADD keyboard-interactive-custom/pam_sshd /etc/pam.d/sshd
ADD zshrc /tmp/
COPY --from=builder /app/termius-pam.so /lib/security/termius-pam.so

RUN chmod +x /usr/bin/entrypoint.sh
CMD /usr/bin/entrypoint.sh
