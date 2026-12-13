# HANDOFF — état consolidé au 13/12/2026

## Point de reprise immédiat
**Phase actuelle : recette technique mono-VM, étape 5.1 achevée pour les collections ; étape 5.2 à préparer.** La conception des modèles est temporairement interrompue pour valider la faisabilité des TP. Ne pas repartir du début, ni recréer les trois cibles, ni relancer l'installation Docker/Ansible sur la VM de référence.

Lire [PROJECT_RULES.md](PROJECT_RULES.md), [ROADMAP.md](ROADMAP.md), [recette et preuves](docs/architecture/MONO_VM_VALIDATION.md) et les [sources de recette](labs/mono-vm-probe/README.md). Le catalogue de référence est [CATALOGUE.md](docs/requirements/CATALOGUE.md), annexe 11/11/2026, 21 h / 3 jours, 40 % théorie et 60 % pratique. L'original contractuel reste côté pilotage privé.

## Contraintes non négociables
- Une seule VM Ubuntu GUI par participant. VM participants propres au début du cours : **Docker et Ansible non installés, aucune image ou cible pédagogique préchargée, aucun conteneur de lab actif**. Les participants installent Docker J1 et Ansible J2. Ne jamais cloner la VM de recette dans son état actuel.
- Le formateur autorise la préparation et modification des VM pour les cours. Préserver CloudShop et ses ressources existantes hors périmètre ; aucun prune ni suppression globale. Pas de secrets, clés, .state, .venv, données personnelles ni notes formateur privées dans Git public.
- Travailler par petites étapes : commandes à exécuter par le formateur dans la VM, attendre et analyser ses sorties, enregistrer les résultats et le prochain jalon dans GitHub. Ne pas annoncer un test réel sans preuve.
- Simulateurs indépendants sur SORIA Académie, diagrammes interactifs sans terminal simulé, supports formateur HTML autonomes avec script oral français simple, APP/VM/VÉRIFIER/PREP, distinction théorie/TP, commandes interprétées et diagnostics. Support participant autonome PDF prévu mais non commencé. URLs site non vérifiées. Ne pas publier les HTML formateur dans ce dépôt public.

## Environnement réel et état à conserver
VM de référence Ubuntu 24.04.5 LTS x86_64, 6 vCPU, 15 GiB RAM visibles (allocation historique 16 Go), stockage 96 Go alloué, racine 95G dont 70G disponibles après recette, 13 GiB RAM disponibles. Docker Engine client/serveur 29.10.2, overlayfs, Compose 5.8.1. Python 3.12.3, ansible-core 2.21.7, Jinja 3.1.6, PyYAML 6.0.4. Docker sans sudo après newgrp docker (groupe déjà configuré ; reconnexion si nécessaire). Socket local unix:///var/run/docker.sock. NFS serveur inactif, rpc.nfsd et mount.nfs absents au préflight. pipx absent au préflight ; installation en classe reste prévue.

Dossier VM : ~/soria-ansible-probe-v1/labs/mono-vm-probe (clone du dépôt public). Sources dans labs/mono-vm-probe, commit initial b85143a2e9ca0c7f6f79ea38aed980fc065a7716 ; correction smoke.yml 121c632e4fdb9e68816da40fb45664ade8736f52. Le ZIP local initial n'est plus nécessaire. Environnement de recette .venv, .state avec clé dédiée et known_hosts, collections sous .state/collections. Ne pas écraser ces dossiers. Projet Compose soriaansibleprobe, réseau soriaansibleprobe_lab, image soria-ansible-probe:local, trois cibles Ubuntu SSH/Python/sudo interne (pas systemd) :
- proxy : 127.0.0.1:22211 -> 22 ; HTTP 127.0.0.1:28083 -> 80.
- web1 : 127.0.0.1:22212 -> 22 ; web2 : 127.0.0.1:22213 -> 22.
- Compte lab, groupes lab/proxies/web, inventaires YAML et INI, clés hôtes distinctes et contrôle strict des empreintes. Cibles logiques conteneurisées, pas VM indépendantes. Pas de socket Docker monté dans les cibles ni mode privilégié. Docker piloté ensuite depuis localhost, pas SSH.
- Les trois cibles sont actives dans les derniers résultats, Nginx installé dans web1/web2 et HAProxy installé dans proxy. Ne pas redémarrer inutilement. Ancien registre CloudShop arrêté et images existantes conservés.

## Tests réels déjà effectués
- Préflight et accès Docker sans sudo : PASS observé.
- SSH 3/3, inventaires YAML/INI, motif web:!web2, ping pong changed=false, facts (Ubuntu 24.04, Python 3.12, docker-init), file idempotent : PASS observé.
- Premier smoke : échec Nginx, fichier /run/nginx.pid vide sans processus. Correction versionnée : vérifier /proc, démarrer conditionnellement plutôt que creates PID. HTTP conservé comme preuve.
- Recette corrigée : marqueur ANSIBLE_SSH_HAPROXY_PROBE_PASS, aucun échec ni unreachable, 12 HTTP alternées web1/web2, 66,30 MiB conteneurs en instantané. Rejeu intégral : changed=0, failed=0, unreachable=0 sur les trois cibles, 12 HTTP alternées, 66,00 MiB conteneurs. Idempotence du playbook en état convergé confirmée. Pas de benchmark de charge, pas de recette complète à froid du kit corrigé.
- Version Ansible et collections relevées : 13/12/2026 — ansible-galaxy collection list -p .state/collections observé : community.docker 5.4.1 et community.library_inventory_filtering_v1 1.1.5, installées dans .state/collections/ansible_collections. Warning DSA de cryptography non bloquant. La version/installation effective de requests n'est pas attestée par cet extrait ; vérifier avec .venv/bin/python -c 'import requests; print(requests.__version__)'. Aucun module community.docker encore exécuté. Ne pas réinstaller les collections ni recréer les trois cibles déjà convergées.
- **Non validés** : automatisation Docker via Ansible, NFS, registre privé TLS/authentifié, Vault/erreurs, et répétition complète des TP finaux sur VM fraîche. La recette Ansible/HAProxy ne valide pas à elle seule les TP Docker réseau/Compose des sections 05/06.

## Livrables pédagogiques et suite
Six modèles 01 v2, 02–06 v1 et sept sections formateur livrés pour relecture selon le [registre des livrables](ROADMAP.md) (tests simulation/Chromium distincts des preuves réelles). Modèle 01 approuvé explicitement ; les demandes de poursuite ne valent pas approbation technique de tout le reste. Section 01 théorique personnelle du formateur conservée. Sections 02–06 conducteurs v2 ; section 07 conducteur initial à guidage précis. Ne pas refaire les livrables inchangés. HTML et ZIP livrés dans les conversations, non archivés dans ce dépôt public ; noms exacts dans ROADMAP.md, récupérer les fichiers si une révision est demandée.

- Modèle 06 / section 07 : V2 nécessaire pour la topologie mono-VM validée ; conserver concepts, inventaires, installation pipx et idempotence ; remplacer IP documentaires et commandes systemctl sur cibles par topologie conteneurs/ports réels, compte lab, clés individuelles. Prévoir création cibles après installation Docker, distinguer PREP et CLASS.
- Modèle 03 / section 04 NFS : réviser après test NFS mono-VM. Deux volumes locaux distincts sur un moteur peuvent illustrer un partage NFS ; ne pas prétendre avoir testé deux hôtes Docker indépendants.
- Modèle 02 / section 03 : vérifier registre privé réel ; HTTP loopback seul ne valide pas TLS/authentification.
- Modèles 07, 08, 09 / sections 08, 09, 10 : à concevoir (ad hoc/playbooks/facts, Vault/blocs/erreurs, automatisation Docker). Modèle 07 suspendu pendant cette recette. Garder périmètre catalogue, QCM et contraintes 21 h ; temps non mesurés. Pas de nouveau modèle avant instruction de reprise du formateur.

## NEXT — action exacte
1. Dans le dossier de recette existant, vérifier requests avec `.venv/bin/python -c 'import requests; print(requests.__version__)'` ; confirmer aussi accès Docker local sans sudo si session changée. Ne pas répéter ansible-galaxy install.
2. Préparer un **nouveau playbook de recette** versionné, dédié à community.docker 5.4.1 : localhost, ansible_connection=local, ansible_python_interpreter={{ ansible_playbook_python }}, ANSIBLE_COLLECTIONS_PATH=$PWD/.state/collections, contexte/socket Docker local. Vérifier documentation exacte des modules et dépendances. Créer une image et un conteneur jetables aux noms dédiés, contrôler l'état, rejouer pour idempotence, tester stop/start et nettoyage ciblé. Refuser les collisions et ne jamais toucher au projet soriaansibleprobe ni à CloudShop. Ne pas prétendre que le playbook existe déjà.
3. Recueillir sortie du formateur ; enregistrer preuve/versions/limites et prochaine action. Puis recette NFS, registre privé ; adapter les modèles sur base de preuves et instruction. Conserver une base participante propre.

Le présent fichier remplace les anciennes étapes obsolètes de HANDOFF ; l'historique détaillé demeure dans MONO_VM_VALIDATION.md et Git.
