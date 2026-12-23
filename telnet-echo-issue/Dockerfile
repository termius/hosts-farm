FROM ubuntu:26.04 AS builder

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends \
    ca-certificates git build-essential autoconf automake autopoint libtool texinfo libncurses-dev libreadline-dev \
    bison help2man gperf rsync

# Clone inetutils and build telnetd from source with patch
WORKDIR /tmp/inetutils-build
RUN git clone https://git.savannah.gnu.org/git/inetutils.git . && \
  ./bootstrap && \
  ./configure --prefix=/usr --localstatedir=/var --sysconfdir=/etc

# Apply patch to disable IAC WILL ECHO
COPY telnet-echo-issue/apply-patch.sh /tmp/
RUN chmod +x /tmp/apply-patch.sh && /tmp/apply-patch.sh

# Build and install telnetd (need to build dependencies first)
RUN cd /tmp/inetutils-build && \
  make -C lib && \
  make -C libinetutils && \
  make -C libtelnet && \
  make -C telnetd && \
  make -C telnetd install && \
  ls -la /usr/libexec/telnetd

FROM base

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends xinetd && \
  rm -rf /var/lib/apt/lists/*

# Ensure telnetd is named in.telnetd and in the expected location for xinetd
COPY --from=builder /usr/libexec/telnetd /usr/libexec/in.telnetd
RUN ln -s /usr/libexec/in.telnetd /usr/sbin/in.telnetd

ADD telnet-echo-issue/telnet /etc/xinetd.d/
COPY --chmod=755 telnet-echo-issue/entrypoint.sh /usr/bin/entrypoint.sh

ENTRYPOINT /usr/bin/entrypoint.sh
