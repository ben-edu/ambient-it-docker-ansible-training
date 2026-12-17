#!/usr/bin/env bash
# VM Support — CP00, diagnostic formateur uniquement.
# Lecture seule : aucune installation, suppression, activation ou modification.
# Exécuter avec bash en utilisateur normal. sudo -n est utilisé seulement
# pour les lectures du moteur Docker déjà actif, si les droits le permettent.
set -u
export LC_ALL=C

section() { printf '\n========== %s ==========\n' "$1"; }
probe() {
    "$@"
    local rc=$?
    if [ "$rc" -ne 0 ]; then printf '[code retour : %s]\n' "$rc"; fi
    return 0
}

section "SYSTEME ET RESSOURCES"
probe grep -E '^(NAME|VERSION|VERSION_ID|ID)=' /etc/os-release
probe uname -m
probe uname -r
probe nproc
probe free -h
probe df -hT /
probe id -u
probe id -g
printf 'Session graphique : %s\n' "${XDG_SESSION_TYPE:-non indiquee}"
printf 'Shell : %s\n' "${SHELL:-non indique}"
probe umask

section "OUTILS DISPONIBLES (sans installation)"
for tool in bash git curl ssh ssh-keygen python3 pipx ansible ansible-playbook ansible-galaxy docker docker-compose podman nerdctl nano vim ip ss openssl; do
    if command -v "$tool" >/dev/null 2>&1; then
        printf '%-20s PRESENT (%s)\n' "$tool" "$(command -v "$tool")"
    else
        printf '%-20s ABSENT\n' "$tool"
    fi
done
if command -v python3 >/dev/null 2>&1; then probe python3 --version; fi
if command -v ansible >/dev/null 2>&1; then probe ansible --version; fi
if command -v docker >/dev/null 2>&1; then probe docker --version; fi

section "PAQUETS INSTALLES"
if command -v dpkg-query >/dev/null 2>&1; then
    dpkg-query -W -f='${db:Status-Abbrev} ${binary:Package} ${Version}\n' 2>/dev/null |
        awk '$1 == "ii" && $2 ~ /^(docker|containerd|runc|ansible|pipx|nfs-|rpcbind|openssh-server|podman)/ {print $2, $3}'
else
    printf 'dpkg-query indisponible : profil Ubuntu/Debian a confirmer.\n'
fi
if command -v snap >/dev/null 2>&1; then
    # Ne pas appeler snap list : cela pourrait solliciter snapd.
    printf 'Snap disponible ; verifier les paquets snap si necessaire.\n'
fi

section "SERVICES ET SOCKETS"
docker_active=no
if command -v systemctl >/dev/null 2>&1; then
    for service in docker.service docker.socket containerd.service ssh.service nfs-server.service rpcbind.service; do
        state=$(systemctl is-active "$service" 2>/dev/null || true)
        printf '%-25s %s\n' "$service" "${state:-inconnu}"
        if [ "$service" = docker.service ] && [ "$state" = active ]; then docker_active=yes; fi
    done
    printf 'Docker utilisateur : '
    systemctl --user is-active docker.service 2>/dev/null || true
else
    printf 'systemctl indisponible ; pas de requete moteur.\n'
fi
for sock in /var/run/docker.sock "${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/docker.sock"; do
    if [ -S "$sock" ]; then probe ls -ld "$sock"; else printf '%s : absent\n' "$sock"; fi
done
printf 'DOCKER_HOST defini : %s\n' "${DOCKER_HOST:+oui}"
printf 'DOCKER_CONTEXT defini : %s\n' "${DOCKER_CONTEXT:+oui}"

section "RESEAU ET PORTS EN ECOUTE"
if command -v ip >/dev/null 2>&1; then probe ip -brief address; fi
if command -v ss >/dev/null 2>&1; then
    probe ss -ltn
else
    printf 'ss indisponible.\n'
fi
printf 'Montages NFS existants (lecture de la table du noyau) :\n'
awk '/ - nfs4? / { print $0 }' /proc/self/mountinfo

section "MOTEUR DOCKER LOCAL — INVENTAIRE SANS MODIFICATION"
# Ne pas interroger un socket si le daemon systeme n'est pas deja actif :
# une requete pourrait le demarrer par activation de socket.
if [ "$docker_active" = yes ] && [ -S /var/run/docker.sock ] && command -v docker >/dev/null 2>&1 && command -v timeout >/dev/null 2>&1; then
    docker_read=(timeout -k 2s 10s env -u DOCKER_HOST -u DOCKER_CONTEXT -u DOCKER_TLS -u DOCKER_TLS_VERIFY -u DOCKER_CERT_PATH -u DOCKER_API_VERSION docker --host unix:///var/run/docker.sock)
    if [ ! -r /var/run/docker.sock ] || [ ! -w /var/run/docker.sock ]; then
        if command -v sudo >/dev/null 2>&1 && sudo -n true 2>/dev/null; then
            docker_read=(timeout -k 2s 10s sudo -n env -u DOCKER_HOST -u DOCKER_CONTEXT -u DOCKER_TLS -u DOCKER_TLS_VERIFY -u DOCKER_CERT_PATH -u DOCKER_API_VERSION docker --host unix:///var/run/docker.sock)
        else
            docker_read=()
            printf 'Acces au socket non disponible sans sudo interactif : inventaire moteur reporte.\n'
        fi
    fi
    if [ "${#docker_read[@]}" -gt 0 ]; then
        probe "${docker_read[@]}" version --format '{{.Server.Version}}'
        probe "${docker_read[@]}" ps -a --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'
        probe "${docker_read[@]}" image ls --format 'table {{.Repository}}\t{{.Tag}}\t{{.Size}}'
        probe "${docker_read[@]}" network ls --format 'table {{.Name}}\t{{.Driver}}'
        probe "${docker_read[@]}" volume ls --format 'table {{.Name}}\t{{.Driver}}'
    fi
else
    printf 'Moteur systeme local absent, inactif ou non confirme ; aucune requete ni activation.\n'
fi

section "ACCES HTTPS (sans authentification)"
if command -v curl >/dev/null 2>&1; then
    for url in https://download.docker.com/ https://pypi.org/ https://galaxy.ansible.com/ https://raw.githubusercontent.com/ https://registry-1.docker.io/v2/; do
        printf '%s : ' "$url"
        probe curl -q --head --silent --show-error --connect-timeout 5 --max-time 10 --output /dev/null --write-out 'HTTP %{http_code}\n' "$url"
    done
    printf 'HTTP 401 sur le registre Docker peut etre normal ; ces sondes ne prouvent pas les droits de pull ni les installations.\n'
else
    printf 'curl absent ; acces HTTPS non teste.\n'
fi

section "FIN CHECK CP00"
printf 'Diagnostic uniquement. Aucun PASS CP00 automatique.\n'
printf 'Examiner les ecarts avant toute preparation ou remise en etat.\n'
