#!/usr/bin/env bash
# Lecture seule : aucune installation, aucun changement de conteneur ou de service.
set -u
printf '\n=== OS / CPU / RAM / DISQUE ===\n'
. /etc/os-release
printf '%s\n' "$PRETTY_NAME"
uname -m; nproc; free -h; df -h / "$HOME"
printf '\n=== OUTILS ===\n'
for c in docker python3 ssh ssh-keygen curl pipx ss; do
  if command -v "$c" >/dev/null; then printf '%s: present\n' "$c"; else printf '%s: absent\n' "$c"; fi
done
python3 --version 2>/dev/null || true
python3 -c 'import venv,ensurepip; print("venv/ensurepip: imports OK")' 2>/dev/null || echo 'venv/ensurepip: a verifier'
printf '\n=== SERVICES / NFS ===\n'
for s in docker ssh nfs-server; do
  status=$(systemctl is-active "$s" 2>/dev/null || true)
  printf '%s: %s\n' "$s" "${status:-non verifiable}"
done
if command -v rpc.nfsd >/dev/null; then echo 'rpc.nfsd: present'; else echo 'rpc.nfsd: absent'; fi
if command -v mount.nfs >/dev/null; then echo 'mount.nfs: present'; else echo 'mount.nfs: absent'; fi
if test -r /proc/filesystems; then grep -E '[[:space:]]nfs(d|4)?$' /proc/filesystems || true; fi
printf '\n=== DOCKER LOCAL ===\n'
if command -v docker >/dev/null; then
  endpoint=$(docker context inspect default --format '{{.Endpoints.docker.Host}}' 2>/dev/null || true)
  if [[ "$endpoint" == unix:///var/run/docker.sock ]]; then
    if [[ -z "${DOCKER_HOST:-}${DOCKER_CONTEXT:-}" ]]; then
      docker --context default version --format 'Client={{.Client.Version}} Server={{.Server.Version}}' 2>/dev/null || echo 'Docker inaccessible sans sudo'
      docker --context default compose version 2>/dev/null || true
      docker --context default info --format 'Conteneurs actifs={{.ContainersRunning}}; securite={{json .SecurityOptions}}' 2>/dev/null || true
    else echo 'DOCKER_HOST/DOCKER_CONTEXT defini: arret du controle Docker'; fi
  else echo 'Contexte default non local ou absent: arret du controle Docker'; fi
fi
printf '\n=== PORTS LAB (sortie vide = aucun listener trouve) ===\n'
if command -v ss >/dev/null; then
  ss -H -ltn | awk '$4 ~ /:(22211|22212|22213|28083|2049|5000)$/ { print $4 }'
else echo 'ss absent: ports non verifies'; fi
printf '\n=== FIN PREFLIGHT (lecture seule, pas une validation) ===\n'
