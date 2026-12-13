# Section 02 — Installation et préparation de l'environnement Docker sous Ubuntu

Statut : support formateur HTML livré pour relecture après approbation du modèle 01 v2 ; aucune manipulation Docker réelle exécutée. Support oral formateur à élaborer par micro-unités après réception et examen du simulateur indépendant 01, développé dans le projet du site SORIA Académie. La progression ci-dessous reste une base à rapprocher du fonctionnement réel du modèle. Les résultats attendus ne sont pas des preuves.

## Progression retenue
| Unité | Sujet | État |
|---|---|---|
| 2.1 | Docker Engine natif / vérifications Ubuntu, architecture, Docker absent | Première proposition disponible ; condenser à l'oral |
| 2.2 | Préparation du dépôt APT officiel : prérequis, clé, source, index | À concevoir et tester |
| 2.3 | Installer les paquets Docker Engine, CLI, containerd, Buildx, Compose ; vérifier service et client/serveur | À concevoir et tester |
| 2.4 | Première démonstration pratique Nginx (ancienne 1.6, transférée intégralement dans son principe) | Conservée, à adapter aux droits et à la version retenus |
| 2.5 | Architecture Docker à partir des manipulations réelles : CLI, API, daemon, images locales, registre, containerd/runc (niveau adapté), conteneur et ports | À concevoir et tester |

## 2.4 — Première démonstration pratique (ancienne 1.6)
- État initial : Docker vient d'être installé et vérifié ; aucune image Nginx préchargée, pas de serveur Nginx installé directement. VM Ubuntu isolée, accès registre, port local 8080 libre, navigateur dans la VM.
- Reprendre le déroulé de la démonstration initiale avec téléchargement explicite désormais en CLASS : `nginx -v` (absence du programme dans PATH, pas preuve exhaustive), `sudo docker pull nginx:alpine`, `sudo docker run -d --name web -p 127.0.0.1:8080:80 nginx:alpine`, `sudo docker ps`, navigateur à http://127.0.0.1:8080, `sudo docker stop web`, rechargement du navigateur, `sudo docker rm web`. Retirer sudo seulement si les droits ont été configurés explicitement et leurs implications expliquées. Tag mutable, relever digest et version pendant le test. Ne pas supprimer l'image pour ce nettoyage.
- Conserver les explications des commandes/options et du flux navigateur → port hôte → conteneur → Nginx, ainsi que le diagnostic de l'ancienne démonstration. Distinguer vérification officielle hello-world (si retenue) et premier serveur web. Le détail de l'inspection et du redémarrage prévu au catalogue reste à couvrir.
- Estimations cibles après condensation de la section 01 à 20–25 min : installation 15–20 min, Nginx 5–10 min, architecture 10–15 min. Non mesurées.

## Références et limites
- https://docs.docker.com/engine/install/ubuntu/
- https://docs.docker.com/get-started/docker-overview/
- VM, version Ubuntu, droits, version Docker et compatibilité à confirmer. Vérifier le catalogue pour la version annoncée (29.9.3), sans la présenter comme vérifiée. Aucune commande réelle déclenchée par l'application web.

## Coordination avec le simulateur 01
Le modèle 01 est distinct de la section 01 introductive déjà clôturée. Il couvre l'installation Docker, le premier conteneur et l'architecture. Le modèle 01 v2 a été approuvé par le formateur ; le PDF participant ultérieur contiendra son lien réel et les commandes essentielles. URL non encore connue ; validation de simulation distincte des tests de lab.

## Livraison formateur — modèle 01 v2
Support local Docker_Ansible_Section_02_Formateur.html (22 écrans), non publié dans le dépôt public. L'ordre est 2.1 Ubuntu (3 min), 2.2 APT (8 min), 2.3 installation et contrôle (8–11 min, dont hello-world comme test technique), 2.4 Nginx/cycle de vie (20 min), 2.5 architecture après pratique (9–11 min), synthèse (1 min). Total indicatif 49–54 min, marge 5–10 min. Capture du modèle v2 et repères A/B/C ; commandes et scripts indépendants, notes dépliables, diagnostic PREP. Nginx est le premier serveur web, pas le premier conteneur si hello-world exécuté. Le parcours Nginx commence par pull explicite, puis run, ps, HTTP, inspect, logs, stop/start/restart, rm, nouvelle instance, nettoyage ; image conservée. Les neuf phases internes sont explorées après la pratique. Navigation, zoom et projection du document testés dans Chromium ; aucune preuve de lab réel. Version finale du support à valider par le formateur.

## Révision v2 — conducteur détaillé (13/12/2026)
Livrable local Docker_Ansible_Section_02_Formateur_v2.html (22 écrans, 104 étapes guidées). Les captures, commandes et script oral complet de la v1 sont conservés ; ce dernier est dépliable. Conducteur principal APP/VM/VÉRIFIER/PREP, avec clics sur libellés réels, zones à observer, phrases à prononcer, commande et vérification. Accès direct aux opérations = état fictif ; changements de paramètres = retour à la vue globale ; navigation manuelle. Les variantes d'erreurs sont uniquement simulées. Fiche PREP entièrement masquée en projection. Contrôle Chromium via set_content : navigation 22 écrans, 104 étapes, volet oral, zoom, projection PREP, largeur mobile ; replay des 5 phases A, des 13 opérations C, des 9 phases run, sélection des composants et erreurs (registre, nom, port, HTTP arrêté, rm actif) ; aucune erreur JS relevée. Contrôle visuel d'un écran. Nouvelle cible 55–65 min hors incidents (marge 5–10 min), non mesurée. Aucun test Docker réel, aucune modification du modèle 01 v2 ni de la section 01. Fichier non publié dans le dépôt public ; en attente de relecture.
