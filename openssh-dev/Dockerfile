FROM ubuntu:26.04 AS builder
ARG OPENSSH_REF=5f98660

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends ca-certificates git build-essential autoconf automake zlib1g-dev libssl-dev

RUN git clone https://github.com/openssh/openssh-portable.git \
    && cd openssh-portable \
    && git checkout ${OPENSSH_REF} \
    && autoreconf \
    && ./configure --prefix=/usr --sysconfdir=/etc/ssh --with-privsep-path=/var/lib/sshd

RUN cd openssh-portable \
    && make -j$(nproc) \
    && make install-nokeys DESTDIR=/out

FROM base

# Replaces the packaged OpenSSH from the base image; its /etc/ssh is kept.
COPY --from=builder /out/usr/ /usr/
RUN mkdir -p /var/lib/sshd && chmod 755 /var/lib/sshd

ADD sshd_configs_raw /tmp/
ADD keys /tmp/
ADD zshrc /tmp/
COPY --chmod=755 openssh-dev/entrypoint.sh sanitize-auth-log.sh /usr/bin/

ENTRYPOINT ["/usr/bin/entrypoint.sh"]
CMD /usr/sbin/sshd -D
