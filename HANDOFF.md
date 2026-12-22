# HANDOFF — état actif au 22/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**Attendre la prochaine instruction explicite du formateur après A06 refondue (PED-037).** A05 livrée dev e40d672, relecture différée faute de temps ; pas d'approbation implicite. A06 seule autorisée directement, sans pratique préalable : [Cours A06](https://staging.soria-academie.fr/cours/infrastructure-as-code/ansible-templates-roles/), dev [14a43ed](https://github.com/ben-edu/soria-academie-web/commit/14a43edbfe197c306f8a7f8502b1dfe05ffb9b61) ; Jenkins dev #438 success, Actions Repository validation #738 et BTS publication QA #207 success, SHA 14a43ed servi sur staging ; navigateur 1440/390 px : copies, rail, simulations et QCM vérifiés, pas d'erreur JS ni débordement horizontal, canonical/noindex/navigation et lien modèle vérifiés. Refonte : six étapes, un seul site.yml cumulatif, quatre fichiers complets du rôle soria_haproxy (defaults, tâches, template et handler), Jinja pour générer les lignes backend et le marqueur roles-v3, explication de la surcharge, simulation du rendu et de l'arborescence, vérification interne/externe et rejeu proposés, détails repliables et QCM ; 50 min indicatives. Le play web A05 est inchangé ; les sept tâches et le handler HAProxy sont conservés dans le rôle, copy remplacé par template, le marqueur attendu devient soria_header. Les preuves A05-13 demeurent le dernier état VM rapporté (trois hôtes 6/0, proxy skipped=1, deux réponses variables-v2, aucun handler). Aucune exécution Ansible/HAProxy sur VM pour A06, aucune recette à froid, aucun test de durée, branche d'erreur, secours T05, variante systemd, disponibilité continue ou HTTP de roles-v3 effectivement démontrés ; CP07/08/09 ouverts. Pas de mise en œuvre A07, promotion, Support ou conducteur autorisés.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 : jalons clos, aucun rejeu imposé. Preuves détaillées et temps non exhaustifs ; ancien browser QA #115 non démontré résolu, suivi technique avant promotion seulement. D04/D05–D08 références adaptables ; Justify D04 à la dernière finition, garder le schéma (PED-013). |
| IaC / Ansible | A01/A02/A04 approuvées, A03 refondue dev d225e58 sans approbation explicite. A05 pratique achevée selon retours, refonte intégrée e40d672 (PED-036), relecture différée. A06 refondue dev 14a43ed (PED-037) ; aucune pratique nouvelle ni approbation. A07–A08 inchangées. Budget 630 min, granularité libre ; durées indicatives seulement. |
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
