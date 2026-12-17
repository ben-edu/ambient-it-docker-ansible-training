#!/usr/bin/env bash
# CHECK D05 : pas de lecture du contenu NFS, pas de montage ni de docker exec.
set -u
source "$(dirname -- "$0")/../lib/docker-local.sh"
[ "$#" -eq 0 ] || die "Usage : bash check-cp03.sh"
docker_ready
section "Conteneurs et montages du TP"
for name in vol03-ephemeral vol03-a vol03-b vol03-web soria-nfs-probe-a soria-nfs-probe-b; do
    echo "$name"
    observe d container inspect --format 'Etat={{.State.Status}} Image={{.Config.Image}} Montages={{json .Mounts}}' "$name"
done
section "Volumes du TP"
for name in vol03-data soria-nfs-probe-a soria-nfs-probe-b; do
    echo "$name"
    observe d volume inspect --format 'Driver={{.Driver}} Options={{json .Options}}' "$name"
done
section "NFS et ports"
observe systemctl is-active nfs-server.service
observe ss -lntup
if [ -r /proc/fs/nfsd/versions ]; then observe cat /proc/fs/nfsd/versions; fi
if command -v exportfs >/dev/null; then observe timeout 5s exportfs -v; fi
if command -v findmnt >/dev/null; then observe findmnt -rn -t nfs,nfs4 -o TARGET,SOURCE,FSTYPE,OPTIONS; fi
echo "Verifier les UID/GID du participant et les permissions du bind local ; ne pas sonder un montage hard bloque."
echo "Absence apres nettoyage normale ; aucune mutation, pas de PASS automatique."
