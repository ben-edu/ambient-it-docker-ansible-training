# Section 04 — Persistance, Volumes, Bind mounts & NFS

Statut : support formateur HTML v2 livré pour relecture le 13/12/2026, sur la base du modèle 03 v1 ; première version livrée précédemment. Aucun TP Docker/NFS réel exécuté.

## Progression initiale (v1, remplacée pour le minutage par la v2)
| Unité | Contenu | Durée indicative |
|---|---|---:|
| 4.1 / A | Couche inscriptible, fichier alpha, stop/start, rm et recréation | 11 min |
| 4.2 / B | Volume nommé vol03-data, partage A/B, RO, retrait refusé, recréation et nettoyage ciblé | 19 min |
| 4.3 / C | Dossier hôte, Nginx sur boucle locale 8081, modification hôte, comparaison RO/RW, retrait du montage | 20 min |
| 4.4 / D | NFSv4, deux hôtes Docker, déclarations locales, montage, écriture/lecture, retrait/recréation, diagnostic | 23 min |
| Synthèse | Vérification des acquis et transition réseaux | 2 min |

Total 75 min non mesurées, marge 10–15 min. Support local Docker_Ansible_Section_04_Formateur.html, 25 écrans, 22 captures du modèle réel, deux fiches PREP masquées en projection. Scripts oraux autonomes, commandes copiables, indications de projection, vérifications et diagnostic. Tests Chromium : 25 écrans, 22 images chargées, sommaire, notes, zoom, copie, projection privée et largeur mobile ; aucune erreur JS relevée. Fichier non publié dans le dépôt public.

## Contrats de lab
- Ubuntu isolée, Docker Engine natif avec sudo, Alpine 3.23 et nginx:alpine repris des sections précédentes ; curl, noms vol03-* libres et port 8081 disponible. Vérifier les tags/digests, la durée et les permissions en PREP.
- A : conserver image, retirer seulement conteneur de test. B : volume neuf jetable, ne retirer qu'après vérification des références et des données. Recréer B pour changer le mode RO ; pas de changement à chaud.
- C : dossier dédié $HOME/docker-model03/site, bind mount vers /usr/share/nginx/html, port 127.0.0.1:8081:80 ; comparer RO/RW avec même UID/GID que l'utilisateur hôte, sous hypothèse rootful natif sans remapping. Conserver dossier après retrait.
- D : serveur NFSv4 dédié préparé avant classe, deux hôtes Docker distincts. Exemple fsid=0, root_squash, UID/GID 1000, AUTH_SYS sur réseau de confiance isolé, TCP 2049 autorisé seulement aux clients. IP documentaires à remplacer ; aucun dimensionnement. Si serveur mutualisé, isoler exports/droits par groupe et adapter la configuration.
- Les objets vol03-nfs sont locaux ; fichiers distants sur export. Retirer les objets locaux ne supprime pas l'export. Conserver données distantes jusqu'à décision explicite. Pannes NFS représentées dans le modèle uniquement ; ne pas couper le réseau en cours d'I/O avec montage hard. Aucun chmod 777, no_root_squash, prune global, ni infrastructure de production.
- Si lab NFS indisponible, démonstration visuelle possible mais objectif pratique non validé. Tester réellement en PREP, consigner preuves, topologie, versions, temps et résultats. Le modèle et les captures ne constituent pas une preuve de TP.

## Références
https://docs.docker.com/engine/storage/
https://docs.docker.com/engine/storage/volumes/
https://docs.docker.com/engine/storage/bind-mounts/
https://docs.docker.com/reference/cli/docker/volume/create/
https://ubuntu.com/server/docs/how-to/networking/install-nfs/

## Révision v2 — conducteur détaillé (13/12/2026)
Fichier local Docker_Ansible_Section_04_Formateur_v2.html, 25 écrans, 106 instructions APP/VM/VÉRIFIER/PREP. Captures, commandes et scripts originaux conservés, compléments dépliables. Guidage par libellés exacts du modèle 03 v1 : contexte, phase, composant, état pédagogique, paramètres RO/RW et erreurs NFS, discours associé, manipulation réelle et contrôle. Les paramètres recalculent la phase courante ; une erreur peut ramener à la première phase bloquée. Les changements RO/RW réels nécessitent la recréation du conteneur. Distinguer VM A, VM B et serveur NFS ; ne pas utiliser les IP documentaires ni provoquer de panne réelle. Le nettoyage final NFS est une opération réelle distincte sans phase correspondante dans D. Deux fiches PREP masquées en projection.

Contrôle Chromium via set_content : parcours des 26 phases, sélections des composants, RO/RW B/C, source bind absente, NFS réseau indisponible/export refusé/écriture refusée ; support : navigation des 25 écrans, 106 étapes, chargement des images, volet oral, zoom, copie, projection privée et largeur mobile. Aucune erreur JS relevée lors de ces essais. Aucun Docker/NFS réel exécuté. Modèle inchangé. Fichier non publié dans le dépôt public.

Durée cible 80–90 min, nominal 85 min (A 13, B 22, C 23, D 25, synthèse 2), marge 10–15 min. Temps estimés non mesurés. Relecture attendue.

## Alerte infrastructure — 13/12/2026
Une seule VM Ubuntu GUI par participant confirmée. Le contrat D supposant deux hôtes Docker et un serveur NFS dédié n'est pas acquis. Étudier un serveur NFS autorisé et isolé (local ou fourni), et deux conteneurs clients via volumes locaux distincts sur un seul moteur ; distinguer explicitement ce TP d'une démonstration multi-hôtes. Aucune solution retenue ni testée. Adapter modèle/support après décision et preuves réelles, conserver objectif NFS.

## Recette NFS — étape 6.1
14/12/2026 — lancement autorisé de la recette NFS mono-VM. Candidat : serveur NFSv4 natif sur la VM de référence, export dédié /srv/soria-nfs-probe, fsid=0 si aucun export existant, AUTH_SYS/root_squash, UID/GID non-root contrôlés, écoute NFS sur 127.0.0.1:2049, v3 désactivée et vérification de toute exposition RPC auxiliaire ; deux volumes Docker driver local distincts sur même moteur, clients A/B, RW/RO et persistance après retrait/recréation puis retrait des volumes. N'est pas un test multi-moteur. Références officielles https://ubuntu.com/server/docs/service-nfs/ et https://docs.docker.com/engine/storage/volumes/. Phase 6.1 préflight sans mutation : versions et droits Docker, contexte/socket et sécurité rootful, modules noyau nfs/nfsd, paquets NFS/rpcbind, état services et ports 111/2049/20048, montages et exports existants, collisions noms/dossier. Attendre sortie avant installation ; si serveur/export existant ou exposition non maîtrisée, arrêter et adapter, ne pas écraser la configuration. Aucune installation ni validation NFS effectuée. Préserver CloudShop et les trois cibles Ansible actives. VM participants propres au départ ; configuration NFS à arbitrer PREP/CLASS sans Docker/Ansible préinstallés.

## Préflight NFS observé — étape 6.2
14/12/2026 — préflight NFS partiellement favorable observé : noyau 7.0.0-43-generic, modules nfs.ko.zst et nfsd.ko.zst disponibles sur disque (chargement/fonctionnement non prouvés), racine 95G/70G disponibles. nfs-kernel-server et nfs-common absents, candidats 1:2.6.4-3ubuntu5.1 ; rpcbind absent, candidat 1.2.6-7ubuntu2. Services nfs-server/rpcbind inactifs ; ss sans listener sur 111/2049/20048, findmnt sans montage NFS, aucun export affiché (collage initial partiellement altéré, à confirmer avant mutation). Docker context default, mais id UID/GID 1000 sans groupe docker actif et accès API permission denied. Dossier de lab non affiché, absence à confirmer. Étape 6.2 : newgrp docker, id, docker info SecurityOptions, docker ps -a, docker volume ls, sudo ls -ld /srv/soria-nfs-probe ; attendre sortie. Avant installation NFS, vérifier exports/config existants et préparer stratégie empêchant démarrage/exposition RPC non maîtrisée (installation peut démarrer des services). Aucun paquet installé, aucun montage créé, aucun changement CloudShop/Ansible. NFS non validé.

## NFS — accès Docker rétabli et installation contrôlée demandée
14/12/2026 — étape 6.2 réussie : newgrp docker, GID effectif 984(docker), Docker accessible sans sudo, SecurityOptions apparmor/seccomp/cgroupns (pas de rootless annoncé). soriaansibleprobe-web1-1/proxy-1/web2-1 Up 9 hours, cloudshop-registry Exited(2) 10 hours, seul volume cloudshop-registry-data, /srv/soria-nfs-probe absent confirmé par sudo ls. Étape 6.3 demandée : installation nfs-kernel-server/nfs-common via apt-get sous policy-rc.d temporaire exit 101 (création sans écrasement, refus si politique existante, retrait par trap), puis systemctl mask --now rpcbind.service rpcbind.socket nfs-server.service ; masques persistants intentionnels jusqu'à configuration (rpcbind restera masqué si NFSv4 seul), aucune suppression de ressources Docker. Vérifier dpkg-query, services inactive/masked, absence listeners 111/2049/20048, exports non commentés et /etc/nfs.conf avant configuration. Documentation Ubuntu NFS et nfs.systemd noble. Installation et absence d'exposition restent à confirmer par sortie réelle ; si erreur ou politique préexistante, arrêter et analyser. Ne pas démarrer NFS avant configuration loopback/NFSv4 et vérification exposition RPC auxiliaire. Étape suivante après preuve : config dédiée fsid=0 si aucun export, root_squash UID/GID explicites (newgrp modifie GID courant), port TCP 2049 loopback uniquement ; ne pas toucher CloudShop ou Ansible.
