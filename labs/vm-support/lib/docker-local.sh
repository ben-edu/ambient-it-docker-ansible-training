# Fonctions communes, Bash. Ne pas executer directement.
export LC_ALL=C
die() { echo "A VERIFIER : $*" >&2; exit 1; }
section() { printf '\n========== %s ==========\n' "$*"; }
docker_ready() {
    command -v docker >/dev/null || die "Client Docker absent."
    command -v timeout >/dev/null || die "timeout absent."
    command -v systemctl >/dev/null || die "systemctl absent."
    systemctl is-active --quiet docker.service || die "Docker inactif ; aucun demarrage automatique."
    [ -S /var/run/docker.sock ] || die "Socket local absent."
    [ -r /var/run/docker.sock ] && [ -w /var/run/docker.sock ] || die "Acces socket insuffisant ; sudo explicite si autorise."
    d version --format '{{.Server.Version}}' >/dev/null || die "API Docker locale inaccessible."
}
d() {
    systemctl is-active --quiet docker.service || return 1
    timeout -k 2s 10s env -u DOCKER_HOST -u DOCKER_CONTEXT -u DOCKER_TLS -u DOCKER_TLS_VERIFY -u DOCKER_CERT_PATH -u DOCKER_API_VERSION docker --host unix:///var/run/docker.sock "$@"
}
observe() { "$@" || echo "Observation indisponible : verifier avant intervention."; }
named_inspect() {
    local list=$1 kind=$2 name=$3 format=$4
    printf '%s : ' "$name"
    if ! grep -Fxq -- "$name" <<< "$list"; then
        echo "ABSENT (normal si non cree ou nettoye)."
    elif ! d "$kind" inspect --format "$format" "$name"; then
        echo "INSPECTION IMPOSSIBLE (disparition ou erreur API) : ne pas confondre avec absence."
        return 1
    fi
}
nfs_mounts() {
    # Ne pas stat() un chemin NFS ; lire seulement la table du noyau.
    awk '/ - nfs4? / { print $0 }' /proc/self/mountinfo
}
