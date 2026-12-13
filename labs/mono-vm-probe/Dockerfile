FROM ubuntu:24.04
RUN printf '#!/bin/sh\nexit 101\n' > /usr/sbin/policy-rc.d \
 && chmod 0755 /usr/sbin/policy-rc.d \
 && apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      openssh-server python3 python3-apt sudo ca-certificates \
 && useradd --create-home --shell /bin/bash lab \
 && printf 'lab ALL=(ALL) NOPASSWD: ALL\n' > /etc/sudoers.d/90-lab \
 && chmod 0440 /etc/sudoers.d/90-lab \
 && visudo -cf /etc/sudoers.d/90-lab \
 && rm -f /etc/ssh/ssh_host_* \
 && rm -rf /var/lib/apt/lists/*
COPY sshd_config /etc/ssh/sshd_config.lab
COPY entrypoint.sh /usr/local/bin/lab-entrypoint
RUN chmod 0755 /usr/local/bin/lab-entrypoint
EXPOSE 22
ENTRYPOINT ["/usr/local/bin/lab-entrypoint"]
