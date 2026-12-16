#!/usr/bin/env bash
# VM Support — CP01 (D01–D03), formateur uniquement.
# Diagnostic local en lecture seule. Pas de sudo implicite, ni activation du moteur.
set -u
export LC_ALL=C

usage() {
    echo "Usage : bash check-cp01.sh [nom-ou-id-conteneur]"
    echo "Diagnostic du moteur Docker local et, en option, d'un conteneur précis."
}
if [ "${1:-}" = --help ] && [ "$#" -eq 1 ]; then usage; exit 0; fi
if [ "$#" -gt 1 ] || { [ "$#" -eq 1 ] && [[ ! "$1" =~ ^[a-zA-Z0-9][a-zA-Z0-9_.-]*$ ]]; }; then
    usage >&2
    exit 2
fi
target=${1:-}
section() { printf '\n========== %s ==========\n' "$1"; }
stop() { printf '\nA VERIFIER : %s\nAucun changement effectue.\n' "$1" >&2; exit 1; }

section "RESSOURCES ET OUTILS"
df -h / || true
df -i / || true
command -v docker || stop "Client Docker absent du PATH (verifier installation D02)."
docker --version || stop "Client Docker non fonctionnel."
command -v systemctl >/dev/null 2>&1 || stop "Profil systemd non confirme."
command -v timeout >/dev/null 2>&1 || stop "timeout indisponible : aucune requete moteur."

section "SERVICES ET SOCKET LOCAL"
if [ -n "${DOCKER_HOST:-}" ] || [ -n "${DOCKER_CONTEXT:-}" ]; then
    echo "Une variable de contexte est definie ; elle sera ignoree pour les lectures locales."
fi
systemctl is-active containerd.service || true
systemctl is-active --quiet docker.service || stop "docker.service non actif ; examiner les services sans les activer automatiquement."
socket=/var/run/docker.sock
[ -S "$socket" ] || stop "Socket systeme Docker absent."
ls -ld "$socket"
if [ ! -r "$socket" ] || [ ! -w "$socket" ]; then
    stop "Acces socket insuffisant ; le formateur peut relancer explicitement avec sudo si autorise. Ne pas modifier les permissions."
fi

# Cible explicite : aucun moteur distant, même si le contexte courant est distant.
# Limiter la duree des requetes, ne pas interroger si le daemon n'est pas actif.
local_docker() {
    systemctl is-active --quiet docker.service || return 1
    timeout 10s env -u DOCKER_HOST -u DOCKER_CONTEXT -u DOCKER_TLS -u DOCKER_TLS_VERIFY -u DOCKER_CERT_PATH -u DOCKER_API_VERSION docker --host "unix://$socket" "$@"
}
section "MOTEUR LOCAL ET CONTENEURS"
local_docker version --format 'Serveur : {{.Server.Version}}' || stop "API locale inaccessible ou requete interrompue."
local_docker ps -a --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}' || stop "Inventaire des conteneurs inaccessible."
if [ -n "$target" ]; then
    section "CONTENEUR DEMANDE"
    local_docker container inspect --format 'Nom={{.Name}} Etat={{.State.Status}} ExitCode={{.State.ExitCode}} PID={{.State.Pid}} OOMKilled={{.State.OOMKilled}}' "$target" ||
        stop "Conteneur absent ou inspection impossible ; verifier le nom et le TP."
    echo "Un conteneur exited (0) ou absent apres nettoyage peut etre normal ; comparer au TP en cours."
fi

section "PORTS TCP EN ECOUTE"
if command -v ss >/dev/null 2>&1; then ss -ltn || true; else echo "ss indisponible."; fi
section "FIN CHECK CP01"
echo "API Docker locale accessible au constat. Aucun PASS CP01 automatique."
echo "Pas de pull, run, start, restart, rm, prune ni modification de droits."
echo "Rapport local : masquer les noms et adresses avant partage."
