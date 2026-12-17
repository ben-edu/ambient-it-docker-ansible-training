# Fonctions communes, Bash. Ne pas executer directement.
export LC_ALL=C
die() { echo "A VERIFIER : $*" >&2; exit 1; }
section() { printf '\n========== %s ==========\n' "$*"; }
docker_ready() {
    command -v docker >/dev/null || die "Client Docker absent."
    command -v timeout >/dev/null || die "timeout absent."
    systemctl is-active --quiet docker.service || die "Docker inactif ; aucun demarrage automatique."
    [ -S /var/run/docker.sock ] || die "Socket local absent."
    [ -r /var/run/docker.sock ] && [ -w /var/run/docker.sock ] || die "Acces socket insuffisant ; sudo explicite si autorise."
}
d() {
    systemctl is-active --quiet docker.service || return 1
    timeout 10s env -u DOCKER_HOST -u DOCKER_CONTEXT -u DOCKER_TLS -u DOCKER_TLS_VERIFY -u DOCKER_CERT_PATH -u DOCKER_API_VERSION docker --host unix:///var/run/docker.sock "$@"
}
observe() { "$@" || echo "Observation indisponible ou objet absent : comparer a la phase du TP."; }
