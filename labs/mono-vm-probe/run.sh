#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
umask 077
project=soriaansibleprobe
image=soria-ansible-probe:local
fail() { printf 'STOP: %s\n' "$*" >&2; exit 1; }
docker_local() { docker --context default "$@"; }
compose() { docker_local compose -p "$project" -f compose.yaml "$@"; }
local_guard() {
  [[ $(id -u) != 0 ]] || fail 'Executer comme utilisateur normal, pas root.'
  [[ -z "${DOCKER_HOST:-}${DOCKER_CONTEXT:-}" ]] || fail 'Contexte Docker surchage.'
  [[ $(docker context inspect default --format '{{.Endpoints.docker.Host}}') == unix:///var/run/docker.sock ]] || fail 'Docker non local.'
  docker_local info >/dev/null
  docker_local compose version
}
ansible_guard() {
  [[ -x .venv/bin/ansible && -f .state/known_hosts ]] || fail 'Environnement de test non initialise.'
  export ANSIBLE_CONFIG="$PWD/ansible.cfg" ANSIBLE_HOST_KEY_CHECKING=True
  export PATH="$PWD/.venv/bin:$PATH"
}
case "${1:-}" in
  start)
    [[ ${2:-} == --confirm-dedicated-lab ]] || fail 'VM de test dediee ou explicitement autorisee requise.'
    local_guard
    [[ ! -e .state && ! -e .venv ]] || fail 'Repertoire deja initialise; ne pas ecraser.'
    [[ -z $(docker_local ps -aq --filter "label=com.docker.compose.project=$project") ]] || fail 'Projet deja present.'
    [[ -z $(docker_local network ls -q --filter "label=com.docker.compose.project=$project") ]] || fail 'Reseau du projet deja present.'
    [[ -z $(docker_local volume ls -q --filter "label=com.docker.compose.project=$project") ]] || fail 'Volume du projet deja present.'
    if docker_local image inspect "$image" >/dev/null 2>&1; then fail 'Tag image deja utilise: ne pas ecraser.'; fi
    command -v ss >/dev/null; command -v ssh >/dev/null; command -v ssh-keygen >/dev/null; command -v curl >/dev/null
    listeners=$(ss -H -ltn)
    [[ -z $(printf '%s\n' "$listeners" | awk '$4 ~ /:(22211|22212|22213|28083)$/ {print $4}') ]] || fail 'Port de test occupe.'
    python3 -c 'import sys; assert (3,12) <= sys.version_info[:2] <= (3,14)' || fail 'Python controleur hors plage 3.12-3.14.'
    mkdir -m 700 .state
    printf '%s\n' "$project" > .state/project
    # Venv prive, pas de modification de Python systeme. Cle jetable unique; jamais dans Git.
    python3 -m venv .venv
    .venv/bin/pip install 'ansible-core>=2.21,<2.22'
    .venv/bin/ansible --version
    .venv/bin/pip freeze > .state/python.lock
    ssh-keygen -q -t ed25519 -N '' -f .state/id_ed25519
    docker_local build -t "$image" .
    docker_local image inspect --format 'Image cible={{.Id}}' "$image"
    compose config --quiet
    compose up -d --no-build
    # Autorite de confiance: cles publiques lues via Docker local, pas via le reseau SSH.
    : > .state/known_hosts
    for pair in proxy:22211 web1:22212 web2:22213; do
      host=${pair%:*}; port=${pair#*:}; key=''
      for attempt in {1..30}; do
        key=$(compose exec -T "$host" cat /etc/ssh/ssh_host_ed25519_key.pub 2>/dev/null || true)
        [[ $key == ssh-ed25519\ * ]] && break
        sleep 1
      done
      [[ $key == ssh-ed25519\ * ]] || fail "Cle hote indisponible: $host"
      printf '[127.0.0.1]:%s %s\n' "$port" "$key" >> .state/known_hosts
    done
    ssh-keygen -lf .state/known_hosts
    cat > .state/ssh_config <<'CONFIG'
Host *
    UserKnownHostsFile .state/known_hosts
    GlobalKnownHostsFile /dev/null
    StrictHostKeyChecking yes
    IdentitiesOnly yes
    BatchMode yes
    ConnectTimeout 5
    UpdateHostKeys no
CONFIG
    # Les trois endpoints doivent annoncer trois cles distinctes.
    [[ $(awk '{print $3}' .state/known_hosts | sort -u | wc -l) == 3 ]] || fail 'Cles hote non individualisees.'
    compose ps
    echo 'PREPARED: cibles creees; lancer test pour verifier.'
    ;;
  test)
    local_guard; ansible_guard
    for pair in proxy:22211 web1:22212 web2:22213; do
      host=${pair%:*}; port=${pair#*:}
      actual=$(ssh -F .state/ssh_config -i .state/id_ed25519 -p "$port" lab@127.0.0.1 hostname)
      [[ "$actual" == "$host" ]] || fail "Cible inattendue: $actual"
      printf 'SSH_OK %s\n' "$host"
    done
    ansible-inventory -i inventory.yml --graph
    ansible-inventory -i inventory.ini --graph
    ansible -i inventory.yml 'web:!web2' --list-hosts
    ansible -i inventory.yml lab -m ansible.builtin.ping
    ansible -i inventory.ini lab -m ansible.builtin.ping
    ansible-playbook -i inventory.yml smoke.yml --syntax-check
    ansible-playbook -i inventory.yml smoke.yml
    replies=''
    for i in {1..12}; do
      body=$(curl -fsS --max-time 5 http://127.0.0.1:28083/)
      case "$body" in web1|web2) replies+="$body ";; *) fail 'Reponse HTTP inattendue';; esac
      sleep 1
    done
    printf 'HTTP: %s\n' "$replies"
    [[ $replies == *web1* && $replies == *web2* ]] || fail 'Deux backends non observes.'
    free -h; df -h /
    ids=$(compose ps -q)
    mapfile -t active_ids <<< "$ids"
    [[ ${#active_ids[@]} -eq 3 && -n ${active_ids[0]} ]] || fail 'Trois conteneurs actifs attendus.'
    docker_local stats --no-stream "${active_ids[@]}"
    echo '=== ANSIBLE_SSH_HAPROXY_PROBE_PASS ==='
    ;;
  cleanup)
    local_guard
    [[ ${2:-} == --confirm-project-cleanup && -f .state/project && $(cat .state/project) == "$project" ]] || fail 'Confirmation ou marqueur absent.'
    # Pas de --volumes, pas de prune, pas de suppression d'image ou de fichiers hote.
    compose down
    echo 'Projet arrete et retire. Cle/venv/image conserves pour audit; ne pas cloner .state.'
    ;;
  *) echo 'Usage: bash run.sh start --confirm-dedicated-lab | test | cleanup --confirm-project-cleanup'; exit 2;;
esac
