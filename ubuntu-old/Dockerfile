ARG UBUNTU_VERSION=12.04
FROM ubuntu:${UBUNTU_VERSION}

RUN sed -i -e 's/archive.ubuntu.com/old-releases.ubuntu.com/g' /etc/apt/sources.list

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update -y && apt-get upgrade -y && \
  apt-get install -y --no-install-recommends \
    locales ca-certificates netbase \
    openssh-server xauth gettext-base \
    vttest tmux byobu vim mc htop curl wget nano less file ncurses-term \
    bb cmatrix libaa-bin \
    zsh git && \
  locale-gen en_US.UTF-8 && update-locale LC_ALL="en_US.UTF-8" && \
  rm -rf /var/lib/apt/lists/*
ENV LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8

ADD sshd_configs_raw /tmp/
ADD keys /tmp/

ADD ubuntu-old/entrypoint.sh /usr/bin/entrypoint.sh
ADD zshrc /tmp/
RUN chmod +x /usr/bin/entrypoint.sh

ENTRYPOINT ["/usr/bin/entrypoint.sh"]
CMD /usr/sbin/sshd -eD
