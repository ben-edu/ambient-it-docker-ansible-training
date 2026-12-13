#!/bin/sh
set -eu
umask 077
# Unlock the account with an unrecorded random password; SSH password auth is disabled.
secret=$(head -c 32 /dev/urandom | base64)
printf 'lab:%s\n' "$secret" | chpasswd
unset secret
install -d -o lab -g lab -m 0700 /home/lab/.ssh
install -o lab -g lab -m 0600 /run/lab-authorized-key.pub /home/lab/.ssh/authorized_keys
mkdir -p /run/sshd
ssh-keygen -A
/usr/sbin/sshd -t -f /etc/ssh/sshd_config.lab
exec /usr/sbin/sshd -D -e -f /etc/ssh/sshd_config.lab
