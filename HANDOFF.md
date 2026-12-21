# HANDOFF — état actif au 21/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**PED-027 — préparer les cibles Ansible hors cours, recette manuelle du formateur.** Scénario et ordre approuvés. Dossier `~/ansible-soria-lab` vide (sortie ls, mode 0700, compte local), contexte default `unix:///var/run/docker.sock` confirmé par sortie ; démon et collisions non encore vérifiés. Le formateur décide de préparer les trois Ubuntu SSH/Python avant l'exercice, sans HAProxy/Nginx, puis d'écrire les outils CP07 après recette manuelle ; les apprenants identifient les cibles et construisent inventaires/vérifient SSH. CP00 initial propre ; préparation après disponibilité de Docker avant Ansible proposée. **Attendre les sorties du précontrôle Docker/ports et récupération manuelle des six fichiers infra épinglés** (voir [dossier A02-02](docs/pedagogy/ANSIBLE_REDESIGN_LOG.md)) ; ensuite seulement clés et build si absence de collision. Ne pas refaire mkdir, écraser fichiers, remplacer un ancien lab ou lancer build/up à l'aveugle. Aucun nouveau script ni site modifiés ni déploiement participants. [Politique VM](docs/architecture/VM_SUPPORT.md).

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 : jalons clos, aucun rejeu imposé. Preuves détaillées et temps non exhaustifs ; ancien browser QA #115 non démontré résolu, suivi technique avant promotion seulement. D04/D05–D08 références adaptables ; Justify D04 à la dernière finition, garder le schéma (PED-013). |
| IaC / Ansible | Intro/matière, A01–A08 refondus et livrés staging selon formateur ; drafts vérifiés. Revue pédagogique et pratique une leçon à la fois, scénario/ordre approuvés, début du précontrôle A02 ; notes A01 à intégrer lors de refonte autorisée, pas de validation globale. Les modifications de dev depuis 6591bdc9 ne touchent pas Ansible. |
| Linux/Réseaux | Six compléments recensés ; Unix Socket refondu via AI Studio et déployé selon formateur. Commit [d2e492b](https://github.com/ben-edu/soria-academie-web/commit/d2e492b8e3b95a447fd4b1e41494bd6ad1fa6f24), MDX + atelier Astro + logique/test vérifiés ; Actions #724/#193 success, TP socat non confirmé. |
| Collaboration | ChatGPT et AI Studio selon lots ; GitHub dev canonique, pull AI Studio effectué régulièrement par le formateur. Main 2867e49d inchangé ; contrôles PED-019 avant push, pas d'écrasement. Pilote dédié abandonné, credential Gemini conservé. |
| Conducteurs | D04 approuvé détenu par formateur, export reçu invalide (Cookie check) ; D05 privé approuvé et conservé, alignement ancien. D06 non créé ; tous à refondre après validation Docker ET Ansible, préférence AI Studio depuis zéro non définitive. |
| VM | CP00 A préparée rapportée, base clonable non validée. Kit CHECK/REPAIR/RESTORE : 10 contrôles Bash et 42 simulations OK le 17/12 ; reste du développement, PREP NFS et recette du kit différés après revue Ansible ; exception CP07 autorisée PED-027 après manuel. |

## Gardes / travaux distincts

- Préserver VM B, CloudShop, NFS, cibles historiques ; interventions VM ciblées et autorisées uniquement. Sauvegarder preuves avant retour CP00/clone. Distinguer preuves, validation formateur et tests.
- PED-024 : futur cours bibliothèques/dépendances au backlog non prioritaire, matière Programming envisagée à arbitrer ultérieurement ; aucune création ni modification du site autorisée.
- Gabarit, commandes simples, résultats interprétés et liens canoniques ; contenu suffisant pour catalogue/TP ; granularité Ansible libre selon PED-026 ; Terraform/intégration, promotion et finitions séparés. Pas de nouveau conducteur ou autre script de support pendant la revue, sauf protection indispensable autorisée et exception CP07 PED-027 après manuel.

## Références de reprise

[Dossier de refonte Ansible](docs/pedagogy/ANSIBLE_REDESIGN_LOG.md) · [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) · [Gabarit](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md) · [Matrice](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [Critères R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [Contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md).
