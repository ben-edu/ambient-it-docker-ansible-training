# HANDOFF — état actif au 22/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**Attendre la validation de la nouvelle A04 par le formateur.** PED-034 : pratique A04 terminée sur Nginx et frontière A04/A05 approuvée ; refonte A04 seule autorisée. [Page A04](https://staging.soria-academie.fr/cours/infrastructure-as-code/ansible-playbooks-taches-idempotence/), sources dev [fa4216a](https://github.com/ben-edu/soria-academie-web/commit/fa4216a1244ebe815618d2db07f09a3e3de91098), Jenkins dev #431 success, GitHub Actions Repository validation #731 et BTS production publication QA #200 success, SHA exact servi et contenu A04 vérifié sur staging, QA navigateur réel 1440/390 px (aperçu et drift, QCM, copie, pas de débordement horizontal ni erreur JS), main SORIA 2867e49d inchangé. Mission et schémas français, site.yml cumulatif en fichiers complets, contrôles et exemple de dérive, QCM. 50 min indicatives, non mesurées. A04-10 état conforme (ok=6 changed=0 chacun), A04-11 check mode (web1 changed=1 prédit, web2=0, 2 skipped chacun), A04-12 réparation réelle (web1 ok=6 changed=1, web2 ok=6 changed=0, URI ok sur les deux). Pas de recette froide, de rejeu après réparation, ni de proxy. Après approbation seulement, reprendre la pratique A05 à partir de site.yml conservé : installer/configurer HAProxy par playbook, vérifier HTTP externe et les deux identités puis rejeu de la pile complète ; réexaminer la source A05 existante (prérequis HAProxy ancien devenu obsolète). CP07/08 ouverts, fichiers complets PED-033, aucun reset, outil Support ni promotion.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 : jalons clos, aucun rejeu imposé. Preuves détaillées et temps non exhaustifs ; ancien browser QA #115 non démontré résolu, suivi technique avant promotion seulement. D04/D05–D08 références adaptables ; Justify D04 à la dernière finition, garder le schéma (PED-013). |
| IaC / Ansible | A01/A02 approuvées, A03 refondue dev d225e58 sans approbation explicite, A04 [fa4216a](https://github.com/ben-edu/soria-academie-web/commit/fa4216a1244ebe815618d2db07f09a3e3de91098) à approuver. A05–A08 inchangées. Budget 630 min, granularité libre ; durée A04 estimée seulement. |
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
