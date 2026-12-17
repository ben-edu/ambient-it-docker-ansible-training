#!/usr/bin/env bash
# CHECK D05 : pas de lecture du contenu NFS, pas de montage ni de docker exec.
set -u
source "$(dirname -- "$0")/../lib/docker-local.sh"
[ "$#" -eq 0 ] || die "Usage : bash check-cp03.sh"
docker_ready
rc=0
section "Conteneurs et montages du TP"
containers=$(d ps -a --format '{{.Names}}') || die "Inventaire conteneurs indisponible."
for name in vol03-ephemeral vol03-a vol03-b vol03-web soria-nfs-probe-a soria-nfs-probe-b; do
    named_inspect "$containers" container "$name" 'Etat={{.State.Status}} Image={{.Config.Image}} User={{.Config.User}} Network={{.HostConfig.NetworkMode}} Ports={{json .HostConfig.PortBindings}} Montages={{json .Mounts}}' || rc=1
done
section "Volumes du TP"
volumes=$(d volume ls --format '{{.Name}}') || die "Inventaire volumes indisponible."
for name in vol03-data soria-nfs-probe-a soria-nfs-probe-b; do
    named_inspect "$volumes" volume "$name" 'Driver={{.Driver}} Options={{json .Options}}' || rc=1
done
section "NFS et ports"
observe systemctl is-active nfs-server.service
observe ss -lntup
if [ -r /proc/fs/nfsd/versions ]; then observe cat /proc/fs/nfsd/versions; fi
if command -v exportfs >/dev/null; then observe timeout -k 2s 5s exportfs -v; else echo "exportfs absent."; fi
observe nfs_mounts
echo "Verifier les UID/GID du participant et les permissions du bind local ; ne pas sonder un montage hard bloque."
echo "Absence apres nettoyage normale ; aucune mutation, pas de PASS automatique."
exit "$rc"
