#!/usr/bin/env python3
"""Simulation CHECK CP00 : API et sondes HTTPS fictives, aucune PREP."""
import json
import os
from pathlib import Path
import socket
import subprocess
import tempfile

source = Path(__file__).resolve().parents[1] / "diagnostics/check-cp00.sh"
mock = r'''#!/usr/bin/env python3
import json, os, sys
from pathlib import Path
name = Path(sys.argv[0]).name
args = sys.argv[1:]
with open(os.environ["CALLS"], "a") as f: f.write(json.dumps([name, *args]) + "\n")
case = os.environ["CASE"]
if name == "systemctl":
    if args == ["is-active", "docker.service"] and case != "inactive": print("active"); sys.exit(0)
    print("inactive"); sys.exit(3)
if name == "curl":
    assert args[:2] == ["-q", "--head"]
    print("HTTP 200"); sys.exit(0)
if name == "sudo": sys.exit(1)
if name == "docker":
    if args == ["--version"]: print("Docker mock"); sys.exit(0)
    assert args[:2] == ["--host", "unix://" + os.environ["MOCK_SOCKET"]]
    assert not any(key in os.environ for key in ("DOCKER_HOST", "DOCKER_CONTEXT", "DOCKER_TLS_VERIFY"))
    cmd = args[2:]
    assert cmd[0] in ("version", "ps", "image", "network", "volume")
    if cmd[0] in ("image", "network", "volume"): assert cmd[1] == "ls"
    if cmd[0] == "version" and case == "api-error": sys.exit(1)
    print("mock"); sys.exit(0)
if name == "dpkg-query": print("ii mock 1")
if name == "ansible": print("ansible mock")
'''
with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    sock = root / "docker.sock"
    server = socket.socket(socket.AF_UNIX)
    server.bind(str(sock))
    script = root / "check.sh"
    script.write_text(source.read_text().replace("/var/run/docker.sock", str(sock)))
    bin_dir = root / "bin"
    bin_dir.mkdir()
    for name in ("docker", "systemctl", "curl", "sudo", "dpkg-query", "ansible"):
        path = bin_dir / name
        path.write_text(mock)
        path.chmod(0o755)
    calls = root / "calls"
    env = dict(os.environ, PATH=f"{bin_dir}:{os.environ['PATH']}", CALLS=str(calls),
               MOCK_SOCKET=str(sock), DOCKER_HOST="tcp://must-not-contact.invalid:2375", DOCKER_CONTEXT="remote", DOCKER_TLS_VERIFY="1")
    def run(case, count):
        calls.write_text("")
        r = subprocess.run(["bash", str(script)], env=dict(env, CASE=case), capture_output=True, text=True, timeout=30)
        assert r.returncode == 0 and "FIN CHECK CP00" in r.stdout, (case, r.stdout, r.stderr)
        log = [json.loads(l) for l in calls.read_text().splitlines()]
        engine = [x for x in log if x[:2] == ["docker", "--host"]]
        assert len(engine) == count, (case, log)
        assert len([x for x in log if x[0] == "curl"]) == 5, (case, log)
        if case == "api-error": assert "[code retour : 1]" in r.stdout
        print("OK CP00 simulation :", case)
    run("inactive", 0)
    run("nominal", 5)
    run("api-error", 5)
    server.close()
    sock.unlink()
    run("socket-missing", 0)
print("4 simulations CHECK CP00 OK ; PREP CP00 non executee.")
