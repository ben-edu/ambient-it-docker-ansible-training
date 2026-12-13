# Ambient IT — prototype mono-VM (formateur, PREP)

**État : préparé, non exécuté sur une VM Docker.** Ce kit n'est pas le TP participant ni une validation de l'environnement. Les scripts sont des outils de recette pour le formateur. Ne pas les lancer sur une VM CloudShop active sans autorisation explicite ; préférer une VM dédiée ou un clone de test réinitialisable.

## Architecture candidate
Une Ubuntu 24.04 GUI par personne ; Ansible natif côté contrôleur (ici environnement virtuel Python privé pour la recette ; installation pipx explicite en classe). Trois conteneurs Ubuntu 24.04 sur un bridge Compose dédié, avec Python, SSH et sudo **interne au conteneur**. Ports SSH 127.0.0.1:22211, 22212, 22213 ; HTTP 127.0.0.1:28083. Aucun montage du socket Docker dans les cibles, aucun conteneur privilégié, aucun réseau host. Les conteneurs partagent le noyau de la VM, pas de haute disponibilité physique. L'authentification se fait par clé jetable locale et empreintes obtenues par le canal Docker de confiance ; pas de désactivation du contrôle d'identité SSH.

## 1 — Lecture seule
Décompresser l'archive dans un dossier de travail distinct de CloudShop, puis `bash preflight.sh`. Ce contrôle ne crée aucun conteneur et ne change aucun service. Vérifier OS, CPU, RAM, disque, accès Docker local, Compose, Python, SSH, ports et état NFS. Communiquer la sortie après lecture ; ne pas communiquer les secrets. L'absence de NFS dans /proc/filesystems ne prouve pas l'absence de support noyau : le module peut ne pas être chargé. L'état des ports n'est pas une garantie de réservation.

## 2 — Recette sur VM dédiée autorisée, après lecture du préflight
Préconditions : Ubuntu 24.04, Python 3.12 à 3.14, paquet python3-venv, Docker Engine natif local et Compose V2 déjà accessibles à l'utilisateur, openssh-client, curl, iproute2, accès aux dépôts APT, Docker Hub et PyPI. Aucun ajout de droit ni installation de paquet hôte par le script. Si un prérequis manque, traiter séparément, ne pas forcer. Une VM avec des workloads non liés ne doit pas servir de banc sans accord et sauvegarde.

```
bash run.sh start --confirm-dedicated-lab
bash run.sh test
```

La première commande installe ansible-core 2.21.x dans `.venv`, fabrique une image locale et démarre les trois cibles. La version exacte et les dépendances résolues sont notées dans `.state/python.lock` ; le tag de base reste mutable pour ce prototype, digest à fixer après essai. La seconde vérifie SSH, les deux inventaires, ping, facts, file/idempotence, installation Nginx et HAProxy par APT/Ansible, HTTP des deux backends. Le démarrage direct des démons convient uniquement aux conteneurs de lab sans systemd ; il ne valide pas les services systemd sur de véritables VM. Les fichiers PID constituent des gardes simples de recette à froid, pas une supervision robuste. En cas d'échec, arrêter et transmettre l'erreur (pas de réinitialisation aveugle). Le marqueur final ne vaut que pour la recette effectivement exécutée ; il n'établit ni capacité simultanée des participants ni validation de tous les TP.

Nettoyage volontaire : `bash run.sh cleanup --confirm-project-cleanup`. Compose down limité au projet ; pas de prune, pas de suppression d'image existante, pas de modification CloudShop, pas de suppression de données NFS. Le kit refuse les collisions de nom/port et une réinitialisation de `.state`. Après audit, retirer uniquement le dossier de test et éventuellement l'image créée par cette recette si elle n'est plus utilisée ; jamais de clonage ou de partage de `.state`, de la clé privée, du venv ou des conteneurs actifs. Ne pas copier un log contenant des informations personnelles dans le dépôt public.

## 3 — Autres gates avant validation complète
- Docker piloté par Ansible en local : future collection community.docker compatible avec la version de core, interpréteur local du venv/pipx et dépendances spécifiques au module ; accès Docker autorisé. Aucun socket monté dans les cibles. Tester création d'une image et d'un conteneur jetables, inspection et redémarrage, sans toucher les autres objets.
- NFS : sur une VM dédiée, vérifier que le noyau et les outils prennent en charge un serveur NFSv4 natif et son accès local. Préparer un export unique avec root_squash, UID/GID vérifiés, accès uniquement depuis la boucle locale et filtrage réseau contrôlé. Tester deux volumes Docker locaux distincts qui montent le même export (écriture d'un côté, lecture de l'autre, retrait puis recréation). Ne pas prétendre avoir testé deux moteurs Docker. Si un serveur est fourni par Ambient IT, préférer un export individualisé. Ne pas installer/reconfigurer NFS sur la VM CloudShop active. Procédure précise après préflight, aucune commande NFS mutante dans ce kit.
- Registre privé : conserver la variante locale HTTP comme explication, mais tester un registre TLS authentifié isolé par VM (ou registre fourni par le centre), avec CA, compte et données de lab dédiés. Ne pas partager les clés/secrets au clonage et ne pas modifier la configuration Docker globale à l'aveugle. Le registre local HTTP n'est pas une preuve du registre privé TLS.
- Avant livraison v2 du modèle 06 et support 07 : valider toutes les étapes de cette recette, enregistrer versions, résultats, durée, ressources ; faire valider les objectifs NFS et registre. Prévoir des VM fraîches pour installer Docker en classe et préparer les cibles SSH seulement après cette installation ; ne pas préexécuter le playbook HAProxy pour les participants.

Références : https://docs.ansible.com/projects/ansible/latest/reference_appendices/release_and_maintenance.html ; https://docs.ansible.com/projects/ansible/latest/collections/community/docker/docker_container_module.html ; https://docs.docker.com/engine/storage/volumes/ .
