# Roadmap — Docker & Ansible

Mise à jour : 17/12/2026. Autorité [PROJECT_RULES](PROJECT_RULES.md) ; point de reprise [HANDOFF](HANDOFF.md) ; preuves datées [RECETTE_LOG](docs/governance/RECETTE_LOG.md) ; corrections et critères [REVUE_INTERMEDIAIRE](docs/pedagogy/REVUE_INTERMEDIAIRE.md). Les jalons ne constituent pas des instructions concurrentes de HANDOFF.

## Jalons et état

| Jalon | État | Dépendance / référence |
|---|---|---|
| Web Docker (8 leçons, modèle central 13 vues) | Conception et approbation staging dev febf9d09, Jenkins #385 ; recette à froid ouverte | [matrice apprenant](docs/pedagogy/SUPPORT_PARTICIPANT.md) |
| Web introduction IaC + modèle Ansible (3 vues, 13 phases) | Introduction V3 approuvée #386 ; modèle V2 approuvé #388, favicon corrigé #392 | [architecture](docs/pedagogy/LEARNING_ARCHITECTURE_REDESIGN.md) |
| Web Ansible 01–08 | Conçu, CI/staging historiques #392–399 ; A08 relecture distincte non confirmée | [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) |
| Revue intermédiaire catalogue | Audit documentaire effectué ; R01–R09 / T01–T08 / CP00–CP11 identifiés, suivi actif dans revue | [revue](docs/pedagogy/REVUE_INTERMEDIAIRE.md) |
| Diagnostic VM & CP00 | A/B diagnostiquées ; préparation A rapportée, réserve sur preuve exhaustive ; base clonable non validée | [VM Support](docs/architecture/VM_SUPPORT.md) / [kit](labs/vm-support/README.md) |
| Recette réelle à froid et conducteur V1 par leçon en parallèle | En cours ; état précis et leçon de reprise uniquement dans HANDOFF ; journal daté pour les résultats | [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) / [journal](docs/governance/RECETTE_LOG.md) |
| Kit Support | Candidats CHECK CP02/CP03 renforcés, plan PREP NFS, REPAIR registre et RESTORE A/B local, tests simulés ajoutés ; validation distincte, PREP applicable et tests VM ouverts, CHECK CP01 réel ouvert | [kit](labs/vm-support/README.md) |
| Retour CP00, sauvegarde preuves et validation clone | À faire après recette et validation kit ; coordination avec Pascal | [VM Support](docs/architecture/VM_SUPPORT.md) |
| QCM, budget 1260 min, matrice et conducteur final | À consolider après résultats et preuves ; aucune durée finale démontrée | [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) |
| Terraform / intégration / revue globale IaC | Lot distinct, sur instruction, ne bloque pas Ambient IT | [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) |
| Promotion SORIA production | Gelée, audit strict + accord explicite | [PROJECT_RULES](PROJECT_RULES.md) |

## Ordre de réalisation restant

1. Priorité formateur (PED-011, 16/12) : D05 → D06 → D07 → D08, une leçon après l'autre, en appliquant le gabarit D04. D05 confiée à Google AI Studio ; export reçu, intégré via PR #99 et fusionné sur dev d965bf78 le 17/12. Staging publié par Jenkins #408, SHA exact et rendu interactif contrôlés. D05 déclaré terminé par le formateur le 17/12, tests effectués ; preuves détaillées CP03/PREP NFS non transmises. Faire le point sur les aides VM jusqu'à CP03 avant D06, sans imposer de rejeu D05. Conducteur D05 créé avec Google AI Studio et approuvé selon confirmation du formateur le 17/12 (première déclaration le 16/12 ; fichier/version et preuves non transmis). Retouche Build Context D04 annulée ; gabarit existant conservé (PED-013). Justify des paragraphes D04 reporté au dernier lot de finition graphique, non prioritaire. Refonte D01–D03 au backlog, après D08 sur instruction ; conducteur D04 à aligner séparément, non validé. Pendant la recette, appliquer les R/T au checkpoint concerné ; conducteur V1 HTML privé préparé avant chaque leçon, testé en parallèle du TP, révisé après preuve et validé par le formateur. Préserver le cours complet. Les statuts détaillés et la seule reprise sont dans HANDOFF ; ne pas relancer un lot déjà rapporté réussi sans raison.
2. Développer et tester les aides VM séparément des TP ; après CP11, corriger les écarts et valider le kit, sauvegarder les preuves, retour CP00, contrôle du clone.
3. Sur instruction, corriger la présentation IaC avant finalisation du conducteur (numérotation, regroupement, rubriques ; critères [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md)). Consolider la sélection par sous-section, le QCM final, les durées, ratio 40/60, marges et conducteur final validés.
4. Terraform/intégration, revue globale IaC et éventuelle production sur décisions distinctes.

**Backlog de finition graphique finale (PED-013) :** réexaminer l'alignement justifié des paragraphes explicatifs D04, uniquement à la toute fin des travaux de conception/refonte et sur autorisation ; préserver la lisibilité mobile et les alignements techniques. Ne bloque aucune leçon. Aucun nouveau schéma Build Context prévu.

## Contraintes et budget

- Le blocage CI Linux de `167ffaca` a été levé par `a3096351` (Jenkins #402, trois Actions success, SHA staging contrôlé). D04 : première révision rejetée ; atelier guidé repensé selon retour et autorisation du formateur. Présentation de la seconde version appréciée, progression à reprendre ; aperçu HTML privé §§01–03 non validé ; Design Kit privé Google AI Studio livré, refonte directe transitoire 4ad75de4 puis export Google reçu et approuvé (PED-010), nouveau gabarit de référence des contenus apprenants. D04 intégré sur staging dev 68c1f809 (#407), CI et rendu vérifiés, conformité au modèle Google confirmée par le formateur ; TP D04 déclaré réussi par le formateur le 16/12 (commandes OK, sorties/durées et justificatifs CP02 non transmis) ; priorité D05–D08 puis refonte D01–D03 (PED-011, voir HANDOFF et journal). Pas de nouveau prérequis Linux ou visite imposée. L'ancien audit de divergence main est historique ; relever le delta exact avant promotion.
- 21 h = 1260 min ; 504 théorie / 756 pratique visées sur l'ensemble, pas par leçon. Budgets indicatifs [revue](docs/pedagogy/REVUE_INTERMEDIAIRE.md) et [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md). Estimations J1 antérieures (325–370 min hors marges, 360–425 avec marges, 365–435 variante distante) non mesurées et non normatives. Recalculer sur les preuves, préserver exigences et qualité du web.
- SSH/HAProxy et NFS partiellement validés dans prototype historique [MONO_VM_VALIDATION](docs/architecture/MONO_VM_VALIDATION.md), pas de recette intégrale. D08 production et variantes non nécessaires au catalogue : sélectionner par sous-section et selon temps, sans les retirer du web.
- Les anciens détails de conception, sources, commits CI, PR, budgets et preuves restent dans [ROADMAP intégral au 2dbf526c](https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/2dbf526ca1a9990e68d5244658438d4b9379c705/ROADMAP.md) et dans les sources Git ; ne pas réutiliser leurs anciens points de reprise.
