FROM base

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends otpw-bin libpam-otpw && \
  rm -rf /var/lib/apt/lists/*

ARG PAM_CONFIG="otp/otp.pam_sshd"
ADD otp/entrypoint.sh /usr/bin/entrypoint.sh
ADD otp/sshd_config /etc/ssh/sshd_config
ADD ${PAM_CONFIG} /etc/pam.d/sshd
ADD otp/otpw /tmp/otpw
ADD zshrc /tmp/

RUN chmod +x /usr/bin/entrypoint.sh
CMD /usr/bin/entrypoint.sh
