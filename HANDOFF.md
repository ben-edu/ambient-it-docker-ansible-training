# HANDOFF — état actif au 15/12/2026

## Point de reprise immédiat
**Phase 1 : leçon 07 conçue et intégrée sur dev ed2209d0 ; confirmer CI/Jenkins/staging, puis relecture et instruction avant leçon 08 — Automatisation Docker (TP final). Main SORIA gelé.**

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
| Ansible 07 | Vault et gestion des erreurs, dev ed2209d0 ; CI/Jenkins/staging à confirmer |
| Ansible 08 | À concevoir sur instruction |
| Revue intermédiaire catalogue | Après Ansible, avant recette complète |
| Recette réelle complète | Ouverte ; preuves partielles conservées |
| Script oral privé | Après recette/correctifs, contrat consolidé ; pas encore rédigé dans la nouvelle architecture |
| Terraform / intégration | Existant préservé ; refonte ultérieure distincte |
| Revue globale IaC | Après Terraform et intégration |
| Promotion SORIA main | Gelée, audit strict et autorisation explicite |

15/12/2026 — le formateur demande la leçon 07. Leçon 06 : dev 10ec6abb, Jenkins #397 et Actions 49547279682/49547279670/49547279758 success ; suite demandée. Leçon 07 « Vault et gestion des erreurs » intégrée SORIA dev ed2209d0bf1c1cef4fd14ea03ffa27f823636656, route /cours/infrastructure-as-code/ansible-vault-gestion-erreurs/, lessonId ansible/07-vault-gestion-erreurs, ordre 702.1, draft:true, hors sitemap et production ; durée web indicative 55 min, budget classe 55 min provisoire. Catalogue : protéger un mot de passe fictif et gérer les erreurs par blocs. Vault : création locale vault-demo.yml avec ansible-vault create, saisie interactive, permissions, header chiffré, distinction secret et mot de passe Vault, vault-check.yml vars_files/assert no_log et debug constant, mot de passe correct/incorrect ; assert et debug sont des contrôles côté contrôleur, pas un test SSH ni une authentification réelle. Aucun secret réel ni fichier déchiffré publié. Compléments view/edit/rekey, encrypt_string, vault-id, limites du chiffrement au repos. Récupération : recovery.yml sur web1, stat/guard d'un chemin dédié sous /tmp/soria-ansible-demo, block assert si absent, rescue file crée le répertoire, always vérifie le résultat, premier passage rescued=1 puis rejeu rescued=0 attendu, aucun effacement ni modification HAProxy/SSH. Cas HTTP en lecture seule avec rescue/fail en complément ; distinguer FAILED, UNREACHABLE, invalidité de tâche et erreur Vault avant tâches, pas de rollback automatique. Documentation officielle Ansible Vault et Blocks vérifiée. Commandes courtes et options expliquées. Aucun CTA modèle : V2 ne représente pas les chemins rescue/always et les phases précédentes sont déjà étudiées ; tableau des deux chemins et manipulations réelles suffisent. Quatre fichiers SORIA modifiés (leçon, ajout ciblé wide, tests publication/navigateur), 17 blocs code décodés dont 3 playbooks, CSS, modèle, builder et leçon 06 inchangés par SHA blob. Aucun TP réel ni syntax-check Ansible exécuté ; CI/Jenkins/staging à confirmer. Prochaine leçon après revue : Automatisation Docker, TP final ; respecter API locale, ressources dédiées, ports et absence de modification des autres labs. Aucun conducteur oral anticipé.

## Ordre actif
Poursuivre la leçon Ansible 08 seulement sur instruction, dans le gabarit approuvé, sans changement CSS global ni autre page. Puis revue intermédiaire Docker/Ansible et couverture catalogue ; recette réelle complète sur VM propre et correctifs ; sélection détaillée, QCM et script oral privé. Terraform/intégration et revue globale IaC distincts. Aucune promotion main sans audit et accord explicite. Autorité : [PROJECT_RULES.md](PROJECT_RULES.md) ; [matrice des modèles](docs/pedagogy/SUPPORT_PARTICIPANT.md).

## Contraintes de reprise
Ne pas rejouer le modèle V1 ni les anciens conducteurs, ni relancer une recette partielle sans instruction. Ne pas cloner la VM de recette. Conserver les sources, cibles et preuves ; aucune purge globale, modification de CloudShop, secret ou intervention infra. Les nouvelles leçons web sont complètes et autonomes ; le script oral n'est pas à écrire avant la recette.

## Environnement réel et état à conserver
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
