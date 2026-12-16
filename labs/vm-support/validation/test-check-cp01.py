#!/usr/bin/env python3
"""Tests hors VM : commandes et présence du socket simulées (aucun Docker réel)."""
import os
from pathlib import Path
import subprocess
import tempfile

source = Path(__file__).resolve().parents[1] / "diagnostics/check-cp01.sh"
subprocess.run(["bash", "-n", str(source)], check=True)
with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    bin_dir = root / "bin"
    bin_dir.mkdir()
    sock_path = root / "docker.sock"
    sock_path.touch()
    # Copie de test uniquement : simuler la présence du socket avec un fichier isolé.
    text = source.read_text()
    assert text.count("/var/run/docker.sock") == 1
    script = root / "check.sh"
    assert text.count('[ -S "$socket" ]') == 1
    script.write_text(text.replace("/var/run/docker.sock", str(sock_path)).replace('[ -S "$socket" ]', '[ -e "$socket" ]'))
    log = root / "calls"
    mocks = {
        "systemctl": '''#!/bin/bash
if [[ "$*" == "is-active --quiet docker.service" ]]; then
    [[ "$CASE" != inactive ]]
else
    echo active
fi
''',
        "docker": '''#!/bin/bash
printf '%s\n' "$*" >> "$CALLS"
if [[ "$*" == "--version" ]]; then echo "Docker mock"; exit 0; fi
[[ -z "${DOCKER_HOST+x}${DOCKER_CONTEXT+x}" ]] || exit 98
[[ "$1" == --host && "$2" == "unix://$MOCK_SOCKET" ]] || exit 99
shift 2
case "$1" in
    version) [[ "$CASE" != api-error ]] || exit 1; echo "Serveur : mock";;
    ps) echo "web alpine Exited (0)";;
    container) [[ "$CASE" != missing-target ]] || exit 1; echo "Nom=/web Etat=exited ExitCode=0 PID=0 OOMKilled=false";;
    *) exit 97;;
esac
''',
        "ss": "#!/bin/bash\necho 'LISTEN mock'\n",
    }
    for name, body in mocks.items():
        p = bin_dir / name
        p.write_text(body)
        p.chmod(0o755)
    env = dict(os.environ, PATH=f"{bin_dir}:{os.environ['PATH']}",
               CALLS=str(log), MOCK_SOCKET=str(sock_path),
               DOCKER_HOST="tcp://must-not-contact.invalid:2375", DOCKER_CONTEXT="remote")
    def run(case, args, expected_rc, expected, engine_calls):
        log.write_text("")
        r = subprocess.run(["bash", str(script), *args], env=dict(env, CASE=case),
                           capture_output=True, text=True, timeout=15)
        assert r.returncode == expected_rc, (case, r.returncode, r.stdout, r.stderr)
        assert expected in r.stdout + r.stderr, (case, r.stdout, r.stderr)
        calls = log.read_text().splitlines()
        assert len([c for c in calls if c.startswith("--host ")]) == engine_calls, (case, calls)
        print(f"OK simulation : {case} {args} (code {r.returncode})")
    run("normal", ["--help"], 0, "Usage", 0)
    run("normal", ["--force"], 2, "Usage", 0)
    run("inactive", [], 1, "docker.service non actif", 0)
    run("api-error", [], 1, "API locale inaccessible", 1)
    run("normal", [], 0, "FIN CHECK CP01", 2)
    run("normal", ["web"], 0, "Etat=exited ExitCode=0", 3)
    run("missing-target", ["web"], 1, "Conteneur absent", 3)
    sock_path.unlink()
    run("normal", [], 1, "Socket systeme Docker absent", 0)
print("8 cas simulés OK ; ne constituent pas une validation sur la VM Ambient IT.")
