# HANDOFF — état actif au 21/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**A03 — installation Nginx : sortie APT partielle, contrôle utile.** Facts précédents : trois Ubuntu 24.04 noble. PED-031 : module défini dès ping local, setup autre module. Retour formateur en réponse à `ansible web -m apt -a 'name=nginx state=present update_cache=yes' -b` : extrait `Setting up nginx (1.24.0-2ubuntu7.23)`, politique `policy-rc.d denied execution of start`, attendu dans le lab, pas une preuve d'échec d'installation. Fin du résultat seulement : hôte(s), statut Ansible et code de retour absents ; installation des deux non démontrée, pas de preuve du service HTTP. **Prochaine action formateur :** `ansible web -m command -a '/usr/sbin/nginx -v'` depuis `~/ansible-soria-lab` (sans become) ; vérifier les deux hôtes, version et rc=0 ; expliquer `command`, qui exécute une commande et peut afficher CHANGED même en lecture seule. Attendre sortie avant configuration/démarrage ; pas de réinstallation. CP07/08 ouverts, HAProxy par playbook à conserver ; pas de modification web ou outil Support. [Dossier](docs/pedagogy/ANSIBLE_REDESIGN_LOG.md).

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 : jalons clos, aucun rejeu imposé. Preuves détaillées et temps non exhaustifs ; ancien browser QA #115 non démontré résolu, suivi technique avant promotion seulement. D04/D05–D08 références adaptables ; Justify D04 à la dernière finition, garder le schéma (PED-013). |
| IaC / Ansible | Intro/matière, A01–A08 refondus et livrés staging selon formateur ; drafts vérifiés. Revue pédagogique et pratique une leçon à la fois, scénario/ordre approuvés, revue A03 en cours après PREP manuel et facts réussis ; notes A01 à intégrer lors de refonte autorisée, pas de validation globale. Les modifications de dev depuis 6591bdc9 ne touchent pas Ansible. |
| Linux/Réseaux | Six compléments recensés ; Unix Socket refondu via AI Studio et déployé selon formateur. Commit [d2e492b](https://github.com/ben-edu/soria-academie-web/commit/d2e492b8e3b95a447fd4b1e41494bd6ad1fa6f24), MDX + atelier Astro + logique/test vérifiés ; Actions #724/#193 success, TP socat non confirmé. |
| Collaboration | ChatGPT et AI Studio selon lots ; GitHub dev canonique, pull AI Studio effectué régulièrement par le formateur. Main 2867e49d inchangé ; contrôles PED-019 avant push, pas d'écrasement. Pilote dédié abandonné, credential Gemini conservé. |
| Conducteurs | D04 approuvé détenu par formateur, export reçu invalide (Cookie check) ; D05 privé approuvé et conservé, alignement ancien. D06 non créé ; tous à refondre après validation Docker ET Ansible, préférence AI Studio depuis zéro non définitive. |
| VM | CP00 A préparée rapportée, base clonable non validée. Kit CHECK/REPAIR/RESTORE : 10 contrôles Bash et 42 simulations OK le 17/12 ; reste du développement, PREP NFS et recette du kit différés après revue Ansible ; PREP manuel CP07 achevé ; outils reportés selon PED-028. |

## Gardes / travaux distincts

- Préserver VM B, CloudShop, NFS, cibles historiques ; interventions VM ciblées et autorisées uniquement. Sauvegarder preuves avant retour CP00/clone. Distinguer preuves, validation formateur et tests.
- PED-024 : futur cours bibliothèques/dépendances au backlog non prioritaire, matière Programming envisagée à arbitrer ultérieurement ; aucune création ni modification du site autorisée.
- Gabarit, commandes simples, résultats interprétés et liens canoniques ; contenu suffisant pour catalogue/TP ; granularité Ansible libre selon PED-026 ; Terraform/intégration, promotion et finitions séparés. Pas de nouveau conducteur ou autre script de support pendant la revue, sauf protection indispensable autorisée et préparation manuelle CP07 achevée, outils reportés (PED-028).

## Références de reprise

[Dossier de refonte Ansible](docs/pedagogy/ANSIBLE_REDESIGN_LOG.md) · [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) · [Gabarit](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md) · [Matrice](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [Critères R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [Contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md).
