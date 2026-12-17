#!/usr/bin/env bash
# CHECK D04, lecture seule. Les objets absents apres nettoyage sont normaux.
set -u
source "$(dirname -- "$0")/../lib/docker-local.sh"
[ "$#" -eq 0 ] || die "Usage : bash check-cp02.sh"
docker_ready
rc=0
section "Images du TP"
images=$(d image ls --format '{{.Repository}}:{{.Tag}}') || die "Inventaire images indisponible."
for image in alpine-soria:1.0 localhost:5000/alpine-soria:1.0 soria-c:single soria-c:multi; do
    named_inspect "$images" image "$image" 'ID={{.Id}} Taille={{.Size}}' || rc=1
done
section "Registre de lab"
containers=$(d ps -a --format '{{.Names}}') || die "Inventaire conteneurs indisponible."
named_inspect "$containers" container registry-lab 'Nom={{.Name}} Image={{.Config.Image}} Etat={{.State.Status}} Ports={{json .HostConfig.PortBindings}}' || rc=1
observe ss -ltn
echo "Si registry-lab est actif et lie uniquement a 127.0.0.1:5000, verifier manuellement /v2/ et tags/list (fiche CP02)."
section "Contexte build"
echo "Verifier dans le HOME du participant (pas celui de root) : docker-model02/alpine et multi ; Dockerfile, hello.sh, .dockerignore, main.c, Dockerfile.single, Dockerfile.multi."
observe df -h /
echo "Aucune mutation ; pas de PASS automatique."
exit "$rc"
