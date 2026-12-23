FROM base

RUN apt-get update -y && \
  apt-get install -y --no-install-recommends pass && \
  rm -rf /var/lib/apt/lists/*

ADD pass/entrypoint.sh /usr/bin/entrypoint.sh
ADD pass/bash_logout /tmp/bash_logout
ADD pass/sshd_config pass/sshd_config_export_key /tmp/
ADD keys /tmp/
ADD zshrc /tmp/

RUN chmod +x /usr/bin/entrypoint.sh
CMD /usr/bin/entrypoint.sh
