FROM base

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends libpam-yubico && \
  rm -rf /var/lib/apt/lists/*

ADD yubikey-pam/entrypoint.sh /usr/bin/entrypoint.sh
ADD yubikey-pam/sshd_config /etc/ssh/sshd_config
ADD yubikey-pam/pam_sshd /etc/pam.d/sshd
ADD yubikey-pam/yubico_passw /var/yubico_passw
ADD zshrc /tmp/

RUN chmod +x /usr/bin/entrypoint.sh
CMD /usr/bin/entrypoint.sh

