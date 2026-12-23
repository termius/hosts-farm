ARG UBUNTU_VERSION=26.04

# Common tools for every host. Other Dockerfiles get this stage as `FROM base`
# through the `base` service in docker-compose.yml.
FROM ubuntu:${UBUNTU_VERSION} AS base

ENV DEBIAN_FRONTEND=noninteractive

# Recommended packages are skipped to keep the image small, so the useful ones
# (xauth, ncurses-term, ca-certificates, less, file, wget, netbase) are listed explicitly.
RUN apt-get update -y && apt-get upgrade -y && \
  apt-get install -y --no-install-recommends \
    locales ca-certificates netbase \
    openssh-server openssh-sftp-server xauth gettext-base syslog-ng \
    vttest tmux byobu vim mc htop curl wget nano less file ncurses-term \
    bb cmatrix libaa-bin \
    zsh git && \
  locale-gen en_US.UTF-8 && update-locale LC_ALL="en_US.UTF-8" && \
  rm -rf /var/lib/apt/lists/*
ENV LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8

# Keep sshd debug messages in auth.log, newer syslog-ng configs drop them
RUN sed -i 's/^filter f_auth .*/filter f_auth { facility(auth, authpriv); };/' /etc/syslog-ng/syslog-ng.conf && \
  grep -q '^filter f_auth { facility(auth, authpriv); };' /etc/syslog-ng/syslog-ng.conf

FROM base

ADD sshd_configs_raw /tmp/
ADD keys /tmp/
ADD zshrc /tmp/
COPY --chmod=755 entrypoint.sh sanitize-auth-log.sh /usr/bin/

RUN cat > /etc/ssh/ssh_banner <<'EOF'
Banner test.
Visit https://google.com to proceed.
EOF

ENTRYPOINT ["/usr/bin/entrypoint.sh"]
CMD /usr/sbin/sshd -D
