"""Garde REPAIR : comparer la configuration au registre D04, sans afficher de secrets."""
import json
import sys

def valid(c, image):
    h = c["HostConfig"]
    cfg = c["Config"]
    return (
        c["Name"] == "/registry-lab"
        and c["State"]["Status"] == "exited"
        and cfg["Image"] == "registry:3"
        and h["PortBindings"] == {"5000/tcp": [{"HostIp": "127.0.0.1", "HostPort": "5000"}]}
        and h["NetworkMode"] in ("default", "bridge")
        and set(c["NetworkSettings"]["Networks"]) == {"bridge"}
        and not any(h.get(k) for k in ("Privileged", "Binds", "Mounts", "VolumesFrom", "Devices", "DeviceRequests", "CapAdd", "SecurityOpt", "Links", "ExtraHosts", "PublishAllPorts"))
        and all(h.get(k) in (None, "", "private") for k in ("PidMode", "IpcMode", "UTSMode", "UsernsMode"))
        and len(c["Mounts"]) == 1
        and all(m["Type"] == "volume" and m["Driver"] == "local" and m["Destination"] == "/var/lib/registry" and m["RW"] for m in c["Mounts"])
        and all(cfg.get(k) == image.get(k) for k in ("Entrypoint", "Cmd", "Env", "User", "WorkingDir", "Healthcheck"))
    )

if __name__ == "__main__":
    try:
        c, image = (json.loads(sys.stdin.readline()) for _ in range(2))
        sys.exit(0 if valid(c, image) else 1)
    except (ValueError, KeyError, TypeError):
        sys.exit(1)
