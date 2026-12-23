FROM base

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends python3 && \
  rm -rf /var/lib/apt/lists/*

ADD gateway-ports/run_http.py /opt/http/run_http.py
ADD gateway-ports/entrypoint.sh /usr/bin/entrypoint.sh
ADD gateway-ports/sshd_config /etc/ssh/sshd_config
ADD keys /tmp/
ADD zshrc /tmp/

RUN chmod +x /usr/bin/entrypoint.sh
CMD /usr/bin/entrypoint.sh
