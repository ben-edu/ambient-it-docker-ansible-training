#!/usr/bin/env bash
# PREP R08 : preflight et plan uniquement. Aucun paquet, fichier ou service modifie.
set -u
export LC_ALL=C
[ "$#" -eq 0 ] || { echo "Usage : bash prepare-cp03-nfs.sh"; exit 2; }
echo "PREP NFS — plan non applique, VM de cours uniquement."
hostname
id
cat /etc/os-release
systemctl is-active nfs-server.service || true
ss -lntup || true
if command -v exportfs >/dev/null; then timeout 5s exportfs -v || true; fi
awk '/ - nfs4? / { print $0 }' /proc/self/mountinfo
if [ -r /proc/fs/nfsd/versions ]; then cat /proc/fs/nfsd/versions; fi
echo "Configuration de reference (ne pas ecraser une configuration existante) :"
cat <<'PLAN'
Paquets : nfs-kernel-server, nfs-common. Examiner les services et ports AVANT installation.
Voir checkpoints/CP03.md et historique mono-VM pour le plan controle (policy-rc.d,
masques rpcbind.service/socket, serveur inactif avant configuration).
Export dedie : /srv/soria-nfs-probe, proprietaire 1000:1000, mode 0755.
Configuration nfsd :
[nfsd]
host=127.0.0.1
port=2049
vers3=n
vers4=y
tcp=y
udp=n
Export :
/srv/soria-nfs-probe 127.0.0.1(rw,sync,fsid=0,no_subtree_check,root_squash,sec=sys)
Drop-in nfs-mountd.service :
[Service]
ExecStart=
ExecStart=/usr/sbin/rpc.mountd --no-tcp --no-udp
STOP si serveur/export existant non dedie, port occupe, montage actif, UID/GID incompatible
ou exposition reseau non maitrisee. Ne pas modifier B, CloudShop ou un service partage.
Apres accord et procedure adaptee : verifier exportfs -v, ss -lntup,
versions NFS et monter manuellement selon D05. Ne jamais arreter un serveur avec mounts hard actifs.
PLAN
echo "Plan seulement : aucune PREP appliquee ni validee."
