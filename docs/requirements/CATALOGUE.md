# Référentiel de départ — Docker & Ansible

Sources : [catalogue public Ambient IT](https://www.ambient-it.net/formation/docker/) · [fiche publique](https://www.ambient-it.net/wp-content/uploads/pdf/Annexe-1-Fiche-descriptive-docker.pdf). L'annexe transmise au formateur, version 11/11/2026 (6 pages), a été consultée le 10/12/2026. La version de cette annexe prime en cas de divergence avec la page publique ; l'original est conservé côté pilotage privé. Synthèse de travail, non reproduction du document.

## Cadre
21 h sur trois jours, 40 % théorie / 60 % pratique ; supports numériques, évaluation QCM en fin de parcours. Public : profils développement, administration système, DevOps et cloud. Bases Linux et SSH, accès Internet, compte GitHub et environnement compatible Docker (Linux/macOS ou Windows avec WSL et Docker Desktop) annoncés comme prérequis. À adapter avec validation du centre pour une solution DaaS. Version Docker 29.9.3 mentionnée dans l'annexe : déclaration du catalogue, pas version installée ni vérifiée.

## Index du périmètre (aucun choix de design)
| Bloc | Thèmes de la fiche | Exercice annoncé |
|---|---|---|
| J1 matin | Conteneur vs VM ; usages, architecture, atouts/limites, autres gestionnaires ; aide CLI et cycle de vie ; images, Dockerfile, Docker Hub, registre privé, multi-stage | Serveur web inspecté et redémarré ; image Alpine personnalisée publiée sur registre privé |
| J1 après-midi | Persistance, volumes, bind, lecture seule et bonnes pratiques ; réseaux et drivers dont overlay | Créer un fichier via bind mount et monter NFS ; réseau bridge avec HAProxy et deux backends |
| J2 matin | Compose, services, volumes, réseaux ; introduction orchestration (Swarm, Kubernetes, OpenShift) | Reprendre HAProxy + deux serveurs web en Compose |
| J2 après-midi | Ansible, déclaratif/impératif, architecture, atouts/limites, installation/configuration, inventaires et inventaire par défaut | Installer Ansible sur le contrôleur, cibler les machines fournies |
| J3 matin | Ad hoc, playbooks, tâches, facts | Installer HAProxy par playbook ; relever les facts HAProxy et web |
| J3 après-midi | Vault et fichiers de mot de passe, gestion des erreurs par blocs, création d'images et de conteneurs et cycle de vie Docker par Ansible | Protéger un mot de passe fictif représentant l'administrateur HAProxy ; créer/gérer images et conteneurs par Ansible |

Annexe originale du 11/11/2026 relue intégralement le 15/12/2026 (6 pages). Les précisions ci-dessus corrigent les omissions de la synthèse initiale, notamment build d'image Ansible, inventaire par défaut et fichiers de mot de passe Vault. L'annexe ne prescrit pas un registre distant TLS/authentifié. La [revue intermédiaire](../pedagogy/REVUE_INTERMEDIAIRE.md) trace chaque exigence, les compléments et critères CP00–CP11.

Ce document décrit les exigences, pas l'état de réalisation. La matrice de couverture et les cas de test se construisent au fil des leçons ; les preuves et limites réelles sont dans [ROADMAP.md](../../ROADMAP.md) et [MONO_VM_VALIDATION.md](../architecture/MONO_VM_VALIDATION.md). La sélection détaillée des sous-sections de classe et le minutage sont régis par [SCRIPT_FORMATEUR_RULES.md](../pedagogy/SCRIPT_FORMATEUR_RULES.md) par leçon avant recette en V1, puis consolidés après preuves ; préserver la couverture web complète des exigences et les prérequis ; granularité/recentrage Ansible selon PED-026. Les exigences de la fiche ne sont ni réduites ni modifiées.

## Références techniques à consulter au moment du bloc
- https://docs.docker.com/
- https://docs.ansible.com/
- https://docs.ansible.com/ansible/latest/collections/community/docker/
