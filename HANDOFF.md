# HANDOFF — état actif au 15/12/2026

## Point de reprise immédiat
**Revue intermédiaire documentaire terminée ; compléments catalogue R01–R09 et contrôles T01–T08 enregistrés. Prochaine action sur instruction : diagnostic VM en lecture seule et préparation CP00 ; R01/R02 avant CP01. Aucun nouveau script ni recette réelle ; main SORIA gelé.**

Dernière décision du formateur : conserver tout le contenu pédagogique SORIA, gérer le temps et la sélection exclusivement dans le futur script oral privé, au niveau exact des sous-sections. Les notions retenues doivent être expliquées complètement ; chaque saut/report doit être explicite, justifié et suivi du repère de reprise. Contrat : [SCRIPT_FORMATEUR_RULES.md](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md). Ne pas produire de conducteur oral ni exécuter de TP avant la phase prévue.

## État actuel
| Jalon | État vérifié |
|---|---|
| Docker 1–8 / matière et projet communs | Approuvés staging dev febf9d09, Jenkins #385 ; modèle central 13 vues ; TP à froid ouverts |
| Introduction IaC | V3 approuvée, staging dev 772257eb, Jenkins #386 |
| Modèle central Ansible | V2 approuvée, dev 1ae19c57 #388 ; 3 vues/13 phases ; favicon et Justify corrigés #392, retour formateur positif |
| Ansible 01 | Architecture et installation, approuvée, dev 6b86abb6 #392 |
| Ansible 02 | Inventaires, SSH et ciblage, dev 7a6dfa59 #393, trois Actions success ; suite demandée |
| Ansible 03 | Ad hoc, modules et facts, dev 17efe7da #394, trois Actions success ; suite demandée |
| Ansible 04 | Playbooks, tâches et idempotence, dev 0ad6f957 #395, trois Actions success ; suite demandée |
| Ansible 05 | Variables, conditions, boucles et handlers, dev d05b6f46 #396, trois Actions success ; suite demandée |
| Ansible 06 | Templates et rôles, dev 10ec6abb #397, trois Actions success ; suite demandée |
| Ansible 07 | Vault et gestion des erreurs, dev ed2209d0 #398, trois Actions success ; suite demandée |
| Ansible 08 | Automatisation Docker (TP final), dev 3f6d5a63 #399, trois Actions success ; relecture distincte non confirmée |
| VM Support | Structure/politique approuvées, README créé ; scripts et validation à réaliser |
| Revue intermédiaire catalogue | Audit documentaire réalisé ; compléments identifiés, preuve réelle ouverte |
| Recette réelle complète | Ouverte ; preuves partielles conservées |
| Script oral privé | Après recette/correctifs, contrat consolidé ; pas encore rédigé dans la nouvelle architecture |
| Terraform / intégration | Existant préservé ; refonte ultérieure distincte |
| Revue globale IaC | Après Terraform et intégration |
| Promotion SORIA main | Gelée, audit strict et autorisation explicite |

15/12/2026 — le formateur demande la leçon 08. Leçon 07 : dev ed2209d0, Jenkins #398 et Actions 49548536532/49548536600/49548536647 success ; suite demandée. Leçon 08 « Automatisation Docker avec Ansible » intégrée SORIA dev 3f6d5a6389f86389df0edfb6469cd80ec0ef6b17, route /cours/infrastructure-as-code/ansible-automatisation-docker/, lessonId ansible/08-automatisation-docker, ordre 702.2, draft:true, hors sitemap et production ; durée web et budget classe indicatifs 110 min. Catalogue : gestion des images et conteneurs. TP final reprend le lab Docker réseaux/Compose : nginx:alpine, haproxy:3.2-alpine, pages Serveur A/B, HAProxy et bridge dédiés soria-final-lb, soria-final-a/b/proxy, HTTP loopback 28084 distinct de 28083 (SSH) et 8083 (Compose). Dossier séparé ~/ansible-soria-docker ; inventaire localhost, connexion locale, ansible_playbook_python, pipx inject ansible-core requests, community.docker 5.4.1 (candidat déjà installé en venv, pas de test API antérieur), contrôle du contexte/socket et droits locaux. become sur localhost avec -K pour le profil rootful/sudo, pas de chmod socket, ajout de groupe ni sudo ansible global ; environnement Python/collections de confiance sur VM personnelle uniquement. module_defaults fixe unix:///var/run/docker.sock. docker-check.yml lecture API, preflight.yml inspecte noms/labels et refuse objets étrangers/réseau partagé, docker-final.yml image_pull not_present, réseau appends, conteneurs started, bind RO, URI vérifie les deux pages. DNS dynamique HAProxy via 127.0.0.11, resolvers et init-addr pour retrouver un backend recréé. Rejeu attendu changed=0 ; docker-absence.yml retire A uniquement, vérification B puis réapplication et rejeu ; docker-inspect.yml exercice autonome ; docker-clean.yml supprime les trois conteneurs et le bridge après contrôle des endpoints ; images et fichiers conservés, aucune purge. Choix des tags mutable repris de Compose ; relever digests et versions pendant recette. Références officielles community.docker (image_pull, network, container, info, module_defaults) et HAProxy DNS consultées ; syntaxe et compatibilité réelles encore à tester. Un CTA connections phase 2 famille Docker, paramètre family=docker allowlisté dans builder, retour #apres-api-docker ; source autonome inchangée. Cinq fichiers SORIA modifiés (leçon, wide, builder, tests publication/navigateur), 23 blocs code décodés dont 7 YAML, CSS, modèle, leçon 07 et Compose identiques par SHA blob. Aucun TP réel ni syntax-check Ansible exécuté ; CI/Jenkins/staging confirmés sur ce SHA : Jenkins #399 et Actions 49553646791/49553646812/49553646864 success. Relecture distincte non confirmée. Les huit leçons sont conçues ; prochaine étape après revue et accord : revue intermédiaire Docker/Ansible et couverture catalogue, pas encore recette ni script oral. Maintenir main gelé.

## Décision VM Support — 15/12/2026
Le formateur approuve [la politique](docs/architecture/VM_SUPPORT.md) et [le kit](labs/vm-support/README.md) : outils pour son usage exclusif, distincts des TP, présents éventuellement sur chaque VM, jamais utilisés par les participants. CP00–CP11, CHECK/REPAIR/RESTORE ; coordination SSH/clonage simple avec Pascal. La VM actuelle n'a pas été inspectée. Aucun script opérationnel créé ni exécuté. La VM du formateur peut devenir base de clonage après retour CP00 et validation.

## Revue intermédiaire — 15/12/2026
15/12/2026 — revue intermédiaire documentaire terminée sur SORIA dev 3f6d5a63, Jenkins #399 et trois Actions success. Les 16 leçons et IaC V3 ont été rouvertes, l'annexe originale du 11/11/2026 (6 pages) relue intégralement. Architecture et fil rouge cohérents, couverture non encore complète : R01–R09 (autres gestionnaires/avantages-limites Docker, help CLI, création de fichier bind RW, overlay, avantages-limites Ansible, inventaire par défaut, Vault mot de passe fictif administrateur HAProxy + fichier de mot de passe, PREP NFS, création réelle d'image par module Ansible) à intégrer avant les checkpoints concernés. Risques T01–T08 : environnement réel, registre, continuité CLI/Compose, pipx/SSH, handlers, umask Vault→Docker, API et simplicité/navigation. Aucun échec VM nouveau constaté ; aucune modification SORIA ou VM, aucun script créé. Plan CP00–CP11 et critères de preuve dans [REVUE_INTERMEDIAIRE.md](docs/pedagogy/REVUE_INTERMEDIAIRE.md). Prochaine action sur instruction : diagnostic en lecture seule de la VM actuelle, définition CP00 ; R01/R02 avant CP01. Les corrections suivantes s'intègrent à la recette dans l'ordre des checkpoints. QCM et oral privé après recette et validation de la base clonable. Main SORIA gelé.

**Correctif IaC différé (15/12/2026)** : numérotation Ansible (1/8)–(8/8), regroupement des parcours Ansible/Terraform et numérotation Terraform selon nombre réel, mise à jour des cinq rubriques Objectifs, Projet de validation, Notions abordées, Compétences, Cours. Critères et périmètre dans [IAC_ROADMAP.md](docs/pedagogy/IAC_ROADMAP.md). À traiter sur instruction, avant finalisation du conducteur, sans bloquer CP00 ; aucune modification site maintenant.

## Ordre actif
Sur instruction : diagnostic VM, coordination Pascal, premier kit CHECK et CP00 ; recette réelle par le formateur avec l'assistant, corrections et outils de support progressifs ; validation kit, retour CP00 et contrôle clone ; sélection détaillée, QCM et script oral privé. Terraform/intégration et revue globale IaC distincts. Aucune promotion main sans audit et accord explicite. Autorité : [PROJECT_RULES.md](PROJECT_RULES.md) ; [matrice des modèles](docs/pedagogy/SUPPORT_PARTICIPANT.md).

## Contraintes de reprise
Ne pas rejouer le modèle V1 ni les anciens conducteurs, ni relancer une recette partielle sans instruction. Ne pas cloner la VM en état de recette ; seule une base revenue à CP00 et validée peut être clonée. Conserver les sources, cibles et preuves ; aucune purge globale, modification de CloudShop, secret ou intervention infra. Les nouvelles leçons web sont complètes et autonomes ; le script oral n'est pas à écrire avant la recette.

## Environnement historique de recette et état à conserver
Ces mesures sont des preuves antérieures ; la VM Ambient IT actuelle doit être diagnostiquée.
VM de référence Ubuntu 24.04.5 LTS x86_64, 6 vCPU, 15 GiB RAM visibles (allocation historique 16 Go), stockage 96 Go alloué, racine 95G dont 70G disponibles après recette, 13 GiB RAM disponibles. Docker Engine client/serveur 29.10.2, overlayfs, Compose 5.8.1. Python 3.12.3, ansible-core 2.21.7, Jinja 3.1.6, PyYAML 6.0.4. Docker sans sudo après newgrp docker (groupe déjà configuré ; reconnexion si nécessaire). Socket local unix:///var/run/docker.sock. NFS initialement absent au préflight, désormais installé et actif sur loopback dans la VM de recette (étapes 6.1–6.8 réussies). pipx absent au préflight ; installation en classe reste prévue.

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
- Version Ansible et collections relevées : 13/12/2026 — ansible-galaxy collection list -p .state/collections observé : community.docker 5.4.1 et community.library_inventory_filtering_v1 1.1.5, installées dans .state/collections/ansible_collections. Warning DSA de cryptography non bloquant. requests 2.34.2 et résolution du module community.docker.docker_container confirmées ensuite. Aucun module community.docker encore exécuté. Ne pas réinstaller les collections ni recréer les trois cibles déjà convergées.
- **Non validés** : automatisation Docker via Ansible, registre privé TLS/authentifié, Vault/erreurs, et répétition complète des TP finaux sur VM fraîche. La recette Ansible/HAProxy ne valide pas à elle seule les TP Docker réseau/Compose des sections 05/06.

## Historique non prescriptif
[Version intégrale antérieure (preuves, livraisons, budgets et décisions historiques, non prescriptive)](https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/35f5dd9626de3eb9d56d6979d1e99f9e08fcf5b2/HANDOFF.md). La version intégrale précédente contient tous les anciens points de reprise, commits, résultats et audits ; les décisions anciennes incompatibles ne sont plus actives. Les fichiers source et les preuves techniques demeurent dans Git et [MONO_VM_VALIDATION.md](docs/architecture/MONO_VM_VALIDATION.md). Le prochain travail autorisé sera déterminé par le formateur.
