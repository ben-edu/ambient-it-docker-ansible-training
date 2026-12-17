#!/usr/bin/env bash
# RESTORE CP03 : recreer un seul conteneur A/B manquant autour d'un volume LOCAL existant.
# Ne cree pas de volume volontairement, ne restaure aucune donnee perdue, pas de NFS.
set -u
source "$(dirname -- "$0")/../lib/docker-local.sh"
[ "$#" -eq 1 ] || die "Usage : bash restore-cp03-volume.sh vol03-a|vol03-b"
target=$1
case "$target" in
    vol03-a) mount='type=volume,source=vol03-data,target=/data,volume-nocopy' ;;
    vol03-b) mount='type=volume,source=vol03-data,target=/data,volume-nocopy,readonly' ;;
    *) die "Seuls vol03-a et vol03-b sont autorises." ;;
esac
docker_ready
check_restore() {
    local containers volume
    containers=$(d ps -a --format '{{.Names}}') || die "Inventaire conteneurs inaccessible."
    if grep -Fxq -- "$target" <<< "$containers"; then die "Conteneur deja present : aucune recreation."; fi
    volume=$(d volume inspect --format '{{.Driver}}|{{json .Options}}|{{.Scope}}' vol03-data) || die "Volume absent/inaccessible : aucune creation automatique."
    case "$volume" in 'local|null|local'|'local|{}|local') ;; *) die "Volume non local standard : aucune action." ;; esac
    image_id=$(d image inspect --format '{{.Id}}' alpine:3.23) || die "Image locale absente ; aucun pull automatique."
    [[ "$image_id" =~ ^sha256:[a-f0-9]{64}$ ]] || die "Image ID inattendu."
}
check_restore
expected_image=$image_id
host=$(hostname) || die "Identite VM indisponible."
echo "VM : $host. Plan : recreer $target seul, autour de vol03-data existant ; aucun rm, pull ni copie initiale."
echo "Confirmer la propriete du volume, le besoin de restauration et l'absence de manipulation concurrente du TP."
read -r -p "Saisir RESTAURER $host $target : " answer || die "Annule."
[ "$answer" = "RESTAURER $host $target" ] || die "Annule."
check_restore
[ "$image_id" = "$expected_image" ] || die "Image modifiee depuis le plan."
# Docker peut creer implicitement un volume s'il est retire en concurrence : reserver le TP
# au formateur pendant cette operation et ne jamais lancer ce script pendant une autre mutation.
d run --pull never -d --name "$target" --mount "$mount" "$image_id" sleep 3600 ||
    die "Creation ou demarrage echoue ; examiner CHECK, ne rien supprimer automatiquement."
d container inspect --format 'Etat={{.State.Status}} Montages={{json .Mounts}}' "$target" ||
    die "Controle apres creation impossible."
echo "Verifier le montage et les donnees utiles selon D05. Aucun PASS automatique."
