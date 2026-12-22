# HANDOFF — état actif au 22/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**Attendre la prochaine instruction explicite du formateur après A07 refondue (PED-038).** A05 relecture différée, A06 refondue directement, aucune approbation implicite. A07 seule autorisée sans pratique préalable : [Cours A07](https://staging.soria-academie.fr/cours/infrastructure-as-code/ansible-vault-gestion-erreurs/), dev [e8a6364](https://github.com/ben-edu/soria-academie-web/commit/e8a6364460e7905729ff7b8898f52f0fdf812283) ; Jenkins dev #439 success, Actions Repository validation #739 success, BTS publication QA #208 success, SHA e8a6364 servi sur staging ; navigateur 1440/390 px : copies, rail, simulations et QCM vérifiés, pas d'erreur JS ni débordement horizontal, canonical/noindex/navigation vérifiés, aucun lien modèle. Six étapes cumulatives depuis A06 : Vault fichier chiffré admin HAProxy fictif, vars_files/pre_tasks/assert/no_log et message constant, phrase interactive puis fichier privé hors Git en 600, sous-shell umask 077, vérifications HTTP A06 extraites sans changement dans tasks/verify.yml et importées dans block/rescue, nouvelle tentative après 2 s sans modification du service, always non assimilé à un succès, simulation pédagogique fail activable par -e puis rejeu normal, schémas français, compléments repliables, six questions ; 55 min indicatives. Core 2.21.7 : Vault lecture correcte/incorrecte et syntax-check du site complet contrôlés hors VM ; pas de recette pratique. A05-13 demeure dernier état VM rapporté (trois hôtes 6/0, proxy skipped=1, deux réponses variables-v2, aucun handler). Aucune exécution Ansible/HAProxy sur VM, aucun exercice de récupération réel, preuve HTTP roles-v3, recette froide, test de durée, vérification CP11 même terminal ou approbation A05/A06/A07. R07 intégré au support, T06 effet umask isolé en source et Bash mais CP10/11 non clos ; CP07/08/09/10 ouverts. Main SORIA 2867e49d inchangé ; A08, kit Support et conducteur non modifiés. Ne pas anticiper A08.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 : jalons clos, aucun rejeu imposé. Preuves détaillées et temps non exhaustifs ; ancien browser QA #115 non démontré résolu, suivi technique avant promotion seulement. D04/D05–D08 références adaptables ; Justify D04 à la dernière finition, garder le schéma (PED-013). |
| IaC / Ansible | A01/A02/A04 approuvées, A03 refondue dev d225e58 sans approbation explicite. A05 pratique achevée selon retours, refonte intégrée e40d672 (PED-036), relecture différée. A06 refondue dev 14a43ed (PED-037) ; aucune pratique nouvelle ni approbation. A07 refondue dev e8a6364 (PED-038) ; approbation/pratique non réalisées. A08 inchangée. Budget 630 min, granularité libre ; durées indicatives seulement. |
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
