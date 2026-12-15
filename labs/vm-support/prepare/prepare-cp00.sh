#!/usr/bin/env bash
# Formateur uniquement : remise à zéro Docker sur une VM de recette jetable.
# Ne pas utiliser sur la VM de réserve. Les données Docker locales sont supprimées.
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
    echo "Exécuter avec sudo bash prepare-cp00.sh."
    exit 1
fi
if ! grep -qx 'VERSION_ID="24.04"' /etc/os-release; then
    echo "Profil Ubuntu 24.04 requis."
    exit 1
fi
if ! systemctl is-active --quiet docker.service; then
    echo "Moteur Docker non actif : vérifier la VM avant de poursuivre."
    exit 1
fi
docker_local=(env -u DOCKER_HOST -u DOCKER_CONTEXT docker --host unix:///var/run/docker.sock)
if [ -n "$("${docker_local[@]}" ps -aq)" ] || [ -n "$("${docker_local[@]}" volume ls -q)" ]; then
    echo "Conteneurs ou volumes présents : arrêt (ne pas utiliser sur la VM de réserve)."
    exit 1
fi
if [ "$("${docker_local[@]}" info --format '{{.DockerRootDir}}')" != /var/lib/docker ]; then
    echo "Stockage Docker non standard : arrêt."
    exit 1
fi
if pgrep -x 'kubelet|k3s|k3s-server|k3s-agent|containerd-shim' >/dev/null; then
    echo "Autre runtime ou workload actif : arrêt."
    exit 1
fi
for dir in /var/lib/docker /var/lib/containerd; do
    if [ -L "$dir" ] || findmnt -rn -o TARGET | grep -E "^$dir(/|$)" >/dev/null; then
        echo "Lien ou montage de stockage détecté : arrêt."
        exit 1
    fi
done

echo "Suppression Docker CE, CLI, Compose, Buildx, containerd.io et données/images locales."
echo "Ubuntu, SSH, Guacamole et les fichiers personnels ne sont pas ciblés."
apt-get purge docker-ce docker-ce-cli docker-ce-rootless-extras docker-buildx-plugin docker-compose-plugin containerd.io

# Vérifier la disparition des paquets avant de toucher aux données.
for pkg in docker-ce docker-ce-cli docker-ce-rootless-extras docker-buildx-plugin docker-compose-plugin containerd.io; do
    if [ "$(dpkg-query -W -f='${db:Status-Abbrev}' "$pkg" 2>/dev/null || true)" = "ii " ]; then
        echo "Paquet encore installé : arrêt."
        exit 1
    fi
done
if systemctl is-active --quiet docker.service || systemctl is-active --quiet containerd.service; then
    echo "Runtime encore actif : arrêt."
    exit 1
fi
rm -rf --one-file-system -- /var/lib/docker /var/lib/containerd /etc/docker
rm -f -- /etc/apt/sources.list.d/docker.sources /etc/apt/sources.list.d/docker.list /etc/apt/keyrings/docker.asc /etc/apt/keyrings/docker.gpg
apt-get update
echo "Préparation terminée. Relancer CHECK CP00 ; aucun PASS automatique."
