#!/usr/bin/env bash
# REPAIR minimal : redemarrer uniquement le registre existant du TP, sans recreer ni effacer.
set -u
source "$(dirname -- "$0")/../lib/docker-local.sh"
[ "$#" -eq 0 ] || die "Usage : bash repair-registry-cp02.sh"
docker_ready
id=$(d container inspect --format '{{.Id}}' registry-lab) || die "Registre absent ; reprendre la commande D04 apres controle du port."
[[ "$id" =~ ^[a-f0-9]{64}$ ]] || die "ID inattendu."
image=$(d container inspect --format '{{.Config.Image}}' "$id") || die "Inspection impossible."
ports=$(d container inspect --format '{{json .HostConfig.PortBindings}}' "$id") || die "Inspection impossible."
network=$(d container inspect --format '{{.HostConfig.NetworkMode}}' "$id") || die "Inspection impossible."
state=$(d container inspect --format '{{.State.Status}}' "$id") || die "Inspection impossible."
[ "$image" = registry:3 ] && [ "$ports" = '{"5000/tcp":[{"HostIp":"127.0.0.1","HostPort":"5000"}]}' ] || die "Objet non conforme au TP."
case "$network" in default|bridge) ;; *) die "Reseau non conforme."; esac
[ "$state" = exited ] || die "Etat non exited ; aucun changement."
echo "VM : $(hostname) ; ID : $id"
echo "Plan : demarrer ce seul conteneur existant. Aucun rm, pull ou changement de configuration."
echo "Confirmer la propriete du TP et l'absence de conflit de port 5000."
ss -ltn || die "Ports non verifiables."
read -r -p "Saisir DEMARRER pour appliquer : " answer
[ "$answer" = DEMARRER ] || die "Annule."
[ "$(d container inspect --format '{{.State.Status}}' "$id")" = exited ] || die "Etat modifie."
d start "$id" || die "Demarrage echoue ; examiner la cause, ne pas supprimer."
observe d container inspect --format 'Etat={{.State.Status}}' "$id"
echo "Verifier /v2/ selon CP02. Aucun PASS automatique."
