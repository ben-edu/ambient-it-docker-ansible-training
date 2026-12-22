# HANDOFF — état actif au 22/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**Attendre la validation explicite du formateur sur A05 refondue (PED-036).** [Cours A05](https://staging.soria-academie.fr/cours/infrastructure-as-code/ansible-variables-conditions-boucles-handlers/), dev [db99b34](https://github.com/ben-edu/soria-academie-web/commit/db99b34a23c9771a8ed8c68f628e17381f909dae) ; contrôles publication A05 et lien modèle corrigés aux dev c14a6a9 et e40d672 ; Jenkins dev #437 success, Actions Repository validation #737 et BTS publication QA #206 success, SHA e40d672 servi sur staging ; navigateur 1440/390 px, copie, rail, simulations et QCM vérifiés, pas d'erreur JS ni débordement horizontal, canonical/noindex/navigation et lien modèle vérifiés. Refonte : six étapes cumulatives depuis A04, six versions complètes de site.yml, haproxy.cfg initial et évolué, rappels template/Jinja, schémas français SSH/HTTP, loop/register, notify/handler et when/fail, détails natifs fermés, QCM de six questions, diagnostic T05 distingué des preuves ; 60 min indicatives. Résultats pratiques rapportés : A05-02 installation 2/1, A05-04 copie 3/1, A05-06 deux curl externes web1/web2 (recap démarrage non fourni), A05-09 trois hôtes 6/0, A05-11 proxy 7/2 et deux identités/header variables-v2 après flush, A05-13 trois hôtes 6/0, proxy skipped=1 pour deux itérations, aucun handler, HTTP correct. Branche fail vraie, secours T05, variante systemd, zéro interruption, HTTP externe après évolution, recette froide et durée non prouvés ; CP07/08/09 ouverts. Aucun début A06, aucune promotion, aucun kit Support ou conducteur autorisés.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 : jalons clos, aucun rejeu imposé. Preuves détaillées et temps non exhaustifs ; ancien browser QA #115 non démontré résolu, suivi technique avant promotion seulement. D04/D05–D08 références adaptables ; Justify D04 à la dernière finition, garder le schéma (PED-013). |
| IaC / Ansible | A01/A02/A04 approuvées, A03 refondue dev d225e58 sans approbation explicite. A05 pratique achevée selon retours (PED-035), refonte intégrée dev db99b34, corrections c14a6a9/e40d672 sur accord PED-036 ; approbation attendue. A06–A08 inchangées. Budget 630 min, granularité libre ; durées A04/A05 estimées seulement. |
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
