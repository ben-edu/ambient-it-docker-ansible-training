#!/usr/bin/env python3
"""Simulation hors VM ; pas de daemon, pas de requete reseau, pas de montage."""
import json
import os
from pathlib import Path
import shutil
import socket
import subprocess
import tempfile

source = Path(__file__).resolve().parents[1]
MOCK = r'''#!/usr/bin/env python3
import json, os, sys
from pathlib import Path
name = Path(sys.argv[0]).name
args = sys.argv[1:]
case = os.environ["CASE"]
log = Path(os.environ["CALLS"])
with log.open("a") as f:
    f.write(json.dumps([name, *args]) + "\n")
if name == "systemctl":
    if args == ["is-active", "--quiet", "docker.service"]:
        sys.exit(case == "inactive")
    print("inactive"); sys.exit(3)
if name == "ss":
    if case == "port-busy":
        print("LISTEN 0 128 127.0.0.1:5000 0.0.0.0:*")
    sys.exit(0)
if name == "hostname":
    print("vm-test"); sys.exit(0)
if name == "exportfs":
    assert args == ["-v"]; sys.exit(0)
assert name == "docker"
assert not any(k in os.environ for k in ("DOCKER_HOST", "DOCKER_CONTEXT", "DOCKER_TLS", "DOCKER_TLS_VERIFY", "DOCKER_CERT_PATH", "DOCKER_API_VERSION"))
assert args[:2] == ["--host", "unix://" + os.environ["MOCK_SOCKET"]]
cmd = args[2:]
cid = "a" * 64
iid = "sha256:" + "b" * 64
vid = "c" * 64
state = Path(os.environ["STATE"])
registered = state.exists()
config = {"Image": "registry:3", "Entrypoint": ["/entrypoint.sh"], "Cmd": ["/etc/distribution/config.yml"], "Env": ["A=B"], "User": "", "WorkingDir": ""}
if cmd[0] == "version":
    if case == "api-error": sys.exit(1)
    print("mock"); sys.exit(0)
if cmd[:2] == ["image", "ls"]:
    if case == "inventory-error": sys.exit(1)
    if case != "empty": print("alpine-soria:1.0")
    sys.exit(0)
if cmd[0] == "ps":
    if case == "inventory-error": sys.exit(1)
    if case in ("nominal", "inspect-error"): print("registry-lab\nvol03-a")
    if case == "restore-existing" or registered and case == "restore-ok": print("vol03-b")
    sys.exit(0)
if cmd[:2] == ["volume", "ls"]:
    if case != "empty": print("vol03-data")
    sys.exit(0)
if cmd[:2] == ["image", "inspect"]:
    if case == "inspect-error" or case == "image-missing": sys.exit(1)
    print(json.dumps(config) if cmd[3] == "{{json .Config}}" else iid if cmd[3] == "{{.Id}}" else "ID=" + iid + " Taille=123")
    sys.exit(0)
if cmd[:2] == ["volume", "inspect"]:
    if case == "volume-missing": sys.exit(1)
    print("local|{\"type\":\"nfs\"}|local" if case == "nfs-volume" else "local|null|local")
    sys.exit(0)
if cmd[:2] == ["container", "inspect"]:
    if case == "inspect-error" or case == "registry-missing": sys.exit(1)
    fmt = cmd[3]
    if fmt == "{{.Id}}": print(cid)
    elif fmt == "{{.Image}}": print(iid)
    elif fmt == "{{range .Mounts}}{{.Name}}{{end}}": print(vid)
    elif fmt == "{{.State.Status}}": print("running" if registered else "exited")
    elif fmt == "{{json .}}":
        print(json.dumps({"Name": "/registry-lab", "State": {"Status": "running" if registered else "exited"},
              "Config": config, "HostConfig": {"NetworkMode": "default",
                  "PortBindings": {"5000/tcp": [{"HostIp": "0.0.0.0" if case == "wrong-port" else "127.0.0.1", "HostPort": "5000"}]},
                  "Privileged": case == "privileged"},
              "NetworkSettings": {"Networks": {"bridge": {}}},
              "Mounts": [{"Type": "volume", "Name": vid, "Driver": "local", "Destination": "/var/lib/registry", "RW": True}]}))
    else: print("Etat=running")
    sys.exit(0)
if cmd == ["start", cid]:
    assert case == "repair-ok"
    state.touch(); sys.exit(0)
if cmd == ["run", "--pull", "never", "-d", "--name", "vol03-b", "--mount", "type=volume,source=vol03-data,target=/data,volume-nocopy,readonly", iid, "sleep", "3600"]:
    assert case == "restore-ok"
    state.touch(); sys.exit(0)
raise AssertionError(cmd)
'''

with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    kit = root / "kit"
    shutil.copytree(source, kit)
    # Modifier uniquement la copie de test ; utiliser un vrai socket Unix inerte.
    sock = root / "docker.sock"
    server = socket.socket(socket.AF_UNIX)
    server.bind(str(sock))
    lib = kit / "lib/docker-local.sh"
    lib.write_text(lib.read_text().replace("/var/run/docker.sock", str(sock)))
    bin_dir = root / "bin"
    bin_dir.mkdir()
    for name in ("docker", "systemctl", "ss", "hostname", "exportfs"):
        p = bin_dir / name
        p.write_text(MOCK)
        p.chmod(0o755)
    calls = root / "calls"
    state = root / "state"
    env = dict(os.environ, PATH=f"{bin_dir}:{os.environ['PATH']}", CALLS=str(calls),
               STATE=str(state), MOCK_SOCKET=str(sock), DOCKER_HOST="tcp://must-not-contact.invalid:2375",
               DOCKER_CONTEXT="remote", DOCKER_TLS_VERIFY="1", DOCKER_API_VERSION="0.0")

    def run(script, case, rc, msg, args=(), answer="", mutation=None, replay=False):
        calls.write_text("")
        if not replay: state.unlink(missing_ok=True)
        r = subprocess.run(["bash", str(kit / script), *args], input=answer, env=dict(env, CASE=case),
                           text=True, capture_output=True, timeout=30)
        assert r.returncode == rc, (script, case, r.returncode, r.stdout, r.stderr)
        assert msg in r.stdout + r.stderr, (script, case, r.stdout, r.stderr)
        log = [json.loads(l) for l in calls.read_text().splitlines()]
        changed = [x[3] for x in log if x[0] == "docker" and x[3] in ("start", "run", "rm", "stop", "restart", "pull", "prune", "create", "exec")]
        assert changed == ([] if mutation is None else [mutation]), (case, log)
        if case in ("inactive", "socket-missing"): assert not any(x[0] == "docker" for x in log), log
        print(f"OK simulation : {script} {case} {args} (code {rc})")

    cp02 = "diagnostics/check-cp02.sh"
    cp03 = "diagnostics/check-cp03.sh"
    repair = "recovery/repair-registry-cp02.sh"
    restore = "recovery/restore-cp03-volume.sh"
    for script in (cp02, cp03):
        run(script, "inactive", 1, "Docker inactif")
        run(script, "api-error", 1, "API Docker locale inaccessible")
        run(script, "inventory-error", 1, "Inventaire")
        run(script, "empty", 0, "ABSENT")
        run(script, "nominal", 0, "Aucune mutation" if script == cp02 else "aucune mutation")
        run(script, "inspect-error", 1, "INSPECTION IMPOSSIBLE")
    run(repair, "registry-missing", 1, "Registre absent")
    run(repair, "wrong-port", 1, "Objet non conforme")
    run(repair, "privileged", 1, "Objet non conforme")
    run(repair, "nfs-volume", 1, "Volume registre non standard")
    run(repair, "port-busy", 1, "Port TCP 5000 occupe")
    run(repair, "repair-ok", 1, "Annule", answer="NON\n")
    run(repair, "repair-ok", 0, "Registre running", answer="DEMARRER vm-test registry-lab\n", mutation="start")
    run(repair, "repair-ok", 1, "etat non exited", replay=True)
    args = ("vol03-b",)
    run(restore, "restore-ok", 1, "Seuls vol03-a", args=("cloudshop-registry",))
    run(restore, "restore-existing", 1, "Conteneur deja present", args=args)
    run(restore, "volume-missing", 1, "Volume absent", args=args)
    run(restore, "nfs-volume", 1, "Volume non local", args=args)
    run(restore, "image-missing", 1, "Image locale absente", args=args)
    run(restore, "restore-ok", 1, "Annule", args=args, answer="NON\n")
    run(restore, "restore-ok", 0, "Aucun PASS", args=args, answer="RESTAURER vm-test vol03-b\n", mutation="run")
    run(restore, "restore-ok", 1, "Conteneur deja present", args=args, replay=True)
    run("prepare/prepare-cp03-nfs.sh", "nominal", 0, "Plan seulement")
    server.close()
    sock.unlink()
    run(cp02, "socket-missing", 1, "Socket local absent")
print("30 simulations CP02/CP03 OK ; aucune preuve VM.")
