# HANDOFF — état actif au 21/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**PED-021 — contrôler le lot actuel sur staging.** Synchronisation documentaire de D05–D08 et des six compléments Linux/Réseaux achevée, sources au [dev fdd83f3](https://github.com/ben-edu/soria-academie-web/commit/fdd83f36ed76595c1fb73897698faefd26d49cc3) ; Repository validation #723 et BTS production QA #192 success. Vérifier Jenkins/SHA servi, catalogue huit Docker, retours de simulateurs, rendu et approbation formateur des révisions ainsi que du lot IaC/Ansible PED-020 déjà livré selon retour. Le précédent [browser QA #115](https://github.com/ben-edu/soria-academie-web/actions/runs/50543906323) (0/8 leçons Docker) n'est pas démontré résolu. Aucun changement de site ni promotion réalisé lors de la synchronisation.

## État courant

| Élément | État vérifié / limite |
|---|---|
| PED-014/016/019 | Build → dev → Jenkins/staging ; main production. Pilote dédié abandonné, credential Gemini conservé sans usage. Nettoyage job Jenkins à confirmer. Développement direct pour le dernier lot (PED-021), AI Studio optionnel ; contrôler diff/ascendance, aucun force push destructif. |
| Docker D01–D08 | Approbation web 18/12 pour anciennes versions ; D05–D08 révisés ensuite, code vérifié, validation nouvelle version ouverte. D01 théorique sans Parcours TP ; D02–D08 pratiques. D04/D05–D08 références adaptables ; [matrice des sources, liens et compléments](docs/pedagogy/SUPPORT_PARTICIPANT.md). Justify D04 à la dernière finition, garder le schéma (PED-013). |
| D04 / CP02 | Export web approuvé PED-010, dev 68c1f809, Jenkins #407 et trois Actions success ; staging contrôlé. TP réussi rapporté le 16/12, preuves détaillées T02/CP02 et temps absents. Conducteur approuvé détenu par formateur ; fichier reçu le 20/12 invalide (Cookie check), vrai HTML à récupérer. |
| D05 / CP03, D06–D08 | D05 testé et déclaré terminé 17/12, conducteur Google AI Studio approuvé, export du 20/12 identique à référence privée. Alignement avec révision 21/12 non acquis ; extraits VM R03/R08 et D06–D08 dans les sources, recette complète à froid et durées non démontrées. Conducteur D06 non créé ; nouveaux conducteurs différés jusqu'à instruction. |
| IaC / Ansible | Intro/matière, A01–A08 refondus, rapportés livrés, titres et draft:true constatés à 6591bdc9 ; aucune modification Ansible dans le delta vers fdd83f3. Revue finale/recette ouvertes. Main immobile 2867e49d. |
| VM | CP00 A préparée rapportée, base clonable non validée. D02 V1/D03 V2 cours/TP/conducteur OK rapportés sans preuves détaillées ; CHECK CP01 réel ouvert ; R/T aux CP concernés. |

## Gardes / travaux distincts

- Kit VM Support : candidats CHECK/REPAIR/RESTORE ; CI 17/12, 10 contrôles Bash et 42 simulations OK. PREP NFS plan/manuelle, recette à froid et développement en parallèle ; pas de mutation avant autorisation. Préserver VM B, CloudShop, NFS et cibles historiques ; sauvegarde preuves puis retour CP00/clone.
- [Gabarit](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md), [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md), catalogue : conserver routes/IDs, sécurité, preuves, séparation formateur et publication. Nouveaux conducteurs suspendus ; Terraform/intégration et promotion distincts.

## Références de reprise

[Critères R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [VM Support](docs/architecture/VM_SUPPORT.md) · [Matrice et continuité](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md). Détails en journal, pas d'ancienne reprise concurrente.
