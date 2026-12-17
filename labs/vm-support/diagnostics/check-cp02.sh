#!/usr/bin/env bash
# CHECK D04, lecture seule. Les objets absents apres nettoyage sont normaux.
set -u
source "$(dirname -- "$0")/../lib/docker-local.sh"
[ "$#" -eq 0 ] || die "Usage : bash check-cp02.sh"
docker_ready
section "Images du TP"
for image in alpine-soria:1.0 localhost:5000/alpine-soria:1.0 soria-c:single soria-c:multi; do
    echo "$image"
    observe d image inspect --format 'ID={{.Id}} Taille={{.Size}}' "$image"
done
section "Registre de lab"
observe d container inspect --format 'Nom={{.Name}} Image={{.Config.Image}} Etat={{.State.Status}} Ports={{json .HostConfig.PortBindings}}' registry-lab
observe ss -ltn
echo "Si registry-lab est actif et lie uniquement a 127.0.0.1:5000, verifier manuellement /v2/ et tags/list (fiche CP02)."
section "Contexte build"
echo "Verifier dans le HOME du participant (pas celui de root) : docker-model02/alpine et multi ; Dockerfile, hello.sh, .dockerignore, main.c."
observe df -h /
echo "Aucune mutation ; pas de PASS automatique."
