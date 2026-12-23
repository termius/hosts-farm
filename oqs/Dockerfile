FROM ubuntu:26.04 AS builder

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends \
    ca-certificates git build-essential autoconf automake cmake zlib1g-dev libssl-dev ninja-build

RUN git clone https://github.com/open-quantum-safe/openssh.git --branch OQS-v10 \
    && cd openssh  \
    && git checkout 3eca538 \
    && ./oqs-scripts/clone_liboqs.sh

RUN cd openssh/oqs-scripts/tmp/liboqs \
    && git checkout 0.14.0

RUN cd openssh \
    && ./oqs-scripts/build_liboqs.sh \
    && ./oqs-scripts/build_openssh.sh

FROM base

# The install prefix is compiled into the binaries, so the path must not change.
# It also holds the ML-DSA host keys.
COPY --from=builder /openssh/oqs-test/tmp /openssh/oqs-test/tmp
COPY --from=builder /openssh/sshd /openssh/sshd
RUN mkdir -p /var/empty

ADD sshd_configs_raw /tmp/
ADD keys /tmp/
COPY --chmod=755 openssh-dev/entrypoint.sh sanitize-auth-log.sh /usr/bin/

ENTRYPOINT ["/usr/bin/entrypoint.sh"]
CMD ["/openssh/sshd", "-f", "/etc/ssh/sshd_config", "-D"]
