#!/usr/bin/env bash
# REPAIR minimal : demarrer uniquement le registre existant du TP, sans recreer ni effacer.
set -u
source "$(dirname -- "$0")/../lib/docker-local.sh"
[ "$#" -eq 0 ] || die "Usage : bash repair-registry-cp02.sh"
docker_ready
id=$(d container inspect --format '{{.Id}}' registry-lab) || die "Registre absent ou inaccessible ; examiner CHECK CP02."
[[ "$id" =~ ^[a-f0-9]{64}$ ]] || die "ID inattendu."
check_registry() {
    local details current image_id image_config volume opts
    current=$(d container inspect --format '{{.Id}}' registry-lab) || die "Registre inaccessible."
    [ "$current" = "$id" ] || die "Objet modifie."
    details=$(d container inspect --format '{{json .}}' "$id") || die "Inspection impossible."
    image_id=$(d container inspect --format '{{.Image}}' "$id") || die "Image non verifiable."
    [[ "$image_id" =~ ^sha256:[a-f0-9]{64}$ ]] || die "Image ID inattendu."
    image_config=$(d image inspect --format '{{json .Config}}' "$image_id") || die "Configuration image inaccessible."
    # Le parseur recoit seulement les donnees inspect, ne les affiche pas.
    printf '%s\n%s\n' "$details" "$image_config" |
        python3 "$(dirname -- "$0")/../lib/verify-registry.py" || die "Objet non conforme au TP ou etat non exited."
    volume=$(d container inspect --format '{{range .Mounts}}{{.Name}}{{end}}' "$id") || die "Volume registre inaccessible."
    [[ "$volume" =~ ^[a-f0-9]{64}$ ]] || die "Volume anonyme attendu ; aucune action."
    opts=$(d volume inspect --format '{{.Driver}}|{{json .Options}}|{{.Scope}}' "$volume") || die "Volume registre inaccessible."
    case "$opts" in 'local|null|local'|'local|{}|local') ;; *) die "Volume registre non standard." ;; esac
}
command -v python3 >/dev/null || die "Python3 absent."
check_port() {
    local listeners
    command -v ss >/dev/null || die "ss absent."
    listeners=$(timeout -k 2s 5s ss -H -ltn 'sport = :5000') || die "Ports non verifiables."
    [ -z "$listeners" ] || die "Port TCP 5000 occupe ; aucune action."
}
check_registry
check_port
host=$(hostname) || die "Identite VM indisponible."
echo "VM : $host ; ID : $id"
echo "Plan : demarrer ce seul conteneur existant. Aucun rm, pull ou changement de configuration."
echo "Confirmer qu'il appartient bien au TP D04 et que la VM est autorisee."
read -r -p "Saisir DEMARRER $host registry-lab : " answer || die "Annule."
[ "$answer" = "DEMARRER $host registry-lab" ] || die "Annule."
check_registry
check_port
d start "$id" || die "Demarrage echoue ou interrompu ; examiner la cause et CHECK avant toute nouvelle action."
state=$(d container inspect --format '{{.State.Status}}' "$id") || die "Etat apres demarrage inaccessible."
[ "$state" = running ] || die "Le registre n'est pas running ; examiner les logs du TP."
echo "Registre running ; verifier /v2/ selon CP02. Aucun PASS automatique."
