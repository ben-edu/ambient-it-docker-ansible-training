# Plan actif — Infrastructure as Code et gestion de configuration
15/12/2026. [Version intégrale antérieure (preuves, livraisons et décisions historiques, non prescriptive)](https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/35f5dd9626de3eb9d56d6979d1e99f9e08fcf5b2/docs/pedagogy/IAC_ROADMAP.md). Autorité générale : [PROJECT_RULES.md](../../PROJECT_RULES.md) ; contrat de sélection classe : [SCRIPT_FORMATEUR_RULES.md](SCRIPT_FORMATEUR_RULES.md). Ce plan ne redéfinit pas les phases globales.

## Architecture et état
Une seule Matière infrastructure-as-code, introduction commune (V3 approuvée #386, route phase-7-1-infra-manuelle-vers-iac et ID préservés), parcours autonomes Ansible et Terraform, puis intégration. L'introduction n'exige pas Phase 6. Les anciens cours Terraform 7.2–7.4 et Ansible 7.5–7.6 restent accessibles jusqu'à audit/remplacement autorisé ; conserver rôles, handlers, templates, génération d'inventaire et chaîne Terraform/Ansible. Même contenu canonique Matière/Projet DevOps à terme ; pas de doublon ni perte de progression, préserver ID et routes. Terraform peut précéder Ansible dans le projet réel, mais n'est pas prérequis pédagogique ni exigence Ambient IT. Refonte Terraform et intégration ultérieures sur instruction.

Modèle Ansible V2 approuvé, dev 1ae19c57 #388 ; 3 vues/13 phases. Source autonome conservée, favicon corrigé #392. Anciennes versions retirées du modèle actif, conservées dans Git. Matrice unique des occurrences : [SUPPORT_PARTICIPANT.md](SUPPORT_PARTICIPANT.md). Les règles de portabilité, Justify, non-régression et retours contextuels sont dans PROJECT_RULES. Aucun changement de source du modèle pour une simple nouvelle leçon.

## Parcours Ansible (8 leçons, granularité actuelle)
| N° | Leçon | État au 15/12 | Priorité pédagogique en classe (à affiner par sous-section après recette) |
|---|---|---|---|
| 01 | Architecture et installation | staging #392, approuvée | Catalogue : architecture, installation et contrôle ; distinguer profils |
| 02 | Inventaires, SSH et ciblage | staging #393, suite demandée | Catalogue inventaires/ciblage, accès strict et préparation indispensables |
| 03 | Commandes ad hoc, modules et facts | staging #394, suite demandée | Catalogue : ad hoc/facts des trois cibles |
| 04 | Playbooks, tâches et idempotence | staging #395, relecture | Catalogue : playbooks/tâches et installation HAProxy ; convergence/contrôles indispensables |
| 05 | Variables, conditions, boucles et handlers | à concevoir sur instruction | Prérequis et approfondissements : sélectionner les usages nécessaires au lab HAProxy/TP final, garder le cours complet |
| 06 | Templates et rôles | à concevoir | Appliquer une structure et génération de configuration utiles ; approfondissements non imposés à classer |
| 07 | Vault et gestion des erreurs | à concevoir | Catalogue : secret de démonstration protégé, block/rescue/always |
| 08 | Automatisation Docker | à concevoir | Catalogue : images et conteneurs gérés par Ansible, TP final réel |

Aucune leçon entière n'est classée comme facultative par simple absence de son titre au catalogue. Après conception et recette, classer chaque sous-section selon le contrat oral : obligation catalogue, prérequis, rappel, saut explicite, report ou option. Les contenus web ne sont pas raccourcis ; le formateur dispose d'un script avec explications complètes et repères précis de navigation. Les quatre dernières leçons restent à concevoir.

## Correspondance catalogue et budget
Référence [CATALOGUE.md](../requirements/CATALOGUE.md), annexe 11/11/2026. J1/J2 matin : Docker 1–7 couvrent le parcours de base, Docker 8 préparation production contient des compléments DevOps (classer par sous-section). J2 après-midi : introduction IaC ciblée, architecture, installation, inventaires. J3 matin : ad hoc, facts, playbooks et tâches, installation HAProxy ; bases nécessaires des leçons 05/06. J3 après-midi : Vault, blocs d'erreurs, automatisation Docker et QCM final.

Budget de travail, non mesuré, proposé avant recette (pas de conducteur final) :
| Créneau | Séquences | Min |
|---|---|---:|
| J2 après-midi | Introduction 25 + architecture 40 + inventaires 65 + préparation/exercices/diagnostics/marge 80 | 210 |
| J3 matin | Ad hoc/facts 45 + playbooks 80 + variables/conditions/boucles/handlers 45 + templates/rôles essentiels 25 + marge 15 | 210 |
| J3 après-midi | Vault/erreurs 55 + TP Docker 110 + QCM 25 + marge 20 | 210 |

Le minutage réel et la classification théorie/pratique doivent être vérifiés sur les 21 h complètes ; ne pas assimiler somme des estimations web au programme obligatoire. Si dépassement, sélectionner explicitement le parcours oral sans retirer les objectifs, prérequis et explications nécessaires ni appauvrir le web. Voir contrat oral.

## Lab et continuité
Une VM Ubuntu GUI propre par apprenant ; Docker/Ansible absents initialement. Contrôleur natif et trois conteneurs Ubuntu 24.04 SSH/Python proxy/web1/web2, compte lab, ports 22211–22213, HTTP du proxy 28083, réseau bridge et clés hôtes distinctes contrôlées. Pas de systemd supposé. Fichiers dans [labs/mono-vm-probe](../../labs/mono-vm-probe) ; préparation manuelle leçon 02 depuis sources épinglées au commit 46b4d7f59b5e4f83aaeb162676e48732dbabf48f. Profil indépendant : machines autorisées, paramètres de connexion, droits, paquets et services réels ; Docker non requis pour Ansible classique. Variantes non testées à valider avant usage.

TP 04 : demo.yml (file/stat, check/diff/rejeu et dérive contrôlée) puis haproxy.cfg et haproxy-lab.yml : plays lab/web/proxies, contrôle de profil, installation Nginx et HAProxy, HTTP des deux backends et rejeu. Mécanismes repris de smoke.yml de recette, mais parcours manuel complet non testé à froid. Variante systemd Debian/Ubuntu dédiée non exécutée. Ne pas modifier haproxy.cfg durant le rejeu de la version initiale ; approfondir rechargement sur changement, register/when/until et handlers dans les leçons suivantes. Préserver les cibles et fichiers.

TP 08 : distinguer gestion de systèmes via SSH (04) et gestion des objets Docker via API locale. localhost/connexion locale, ansible_playbook_python, collection community.docker et dépendances appropriées ; pas de socket monté dans les cibles SSH, pas de Docker distant. Candidat 28084 distinct de 28083. Proposition à mettre en oeuvre : image/conteneur simple si nécessaire, puis réutilisation de l'architecture HAProxy + deux Nginx déjà construite via CLI/Compose, noms/bridge dédiés, modules images/réseau/conteneurs/bindings, vérification HTTP/inspection, rejeu, redémarrage/absence et nettoyage ciblé. Préserver SSH/NFS/CloudShop. Versions exactes, droits API, dépendances pipx et disponibilité des ports à vérifier ; playbook final non encore conçu. Recette du 13/12 : community.docker 5.4.1, requests 2.34.2 et résolution du module docker_container observées en venv, aucun appel de module à l'API Docker exécuté. Voir [MONO_VM_VALIDATION.md](../architecture/MONO_VM_VALIDATION.md).

## Clôture
Après les leçons 05–08, revue intermédiaire Docker/Ansible : conformité catalogue, cohérence des pages, liens, continuité et preuve à produire, exigences QCM. Puis recette réelle complète sur VM propre, corrections, sélection détaillée et script privé (voir règles générales). Terraform ne bloque pas cette mission. Revue globale finale de toute la matière IaC seulement après Terraform/intégration : syllabus, objectifs, notions, compétences, outils, cours, prérequis, durées/niveaux, organisation et numérotation, réutilisation canonique Projet et dépendances, routes/IDs, responsive et accessibilité, CI, staging et revue formateur. Aucune promotion main sans audit strict et autorisation explicite.
